#!/usr/bin/env lua
-- deob.lua
--
-- Prometheus deobfuscator. Works on any Prometheus output regardless of preset,
-- seed or generated layout, because nothing here depends on a particular
-- opcode numbering:
--
--   1. the chunk is parsed with Prometheus's own parser,
--   2. the wrapper, the anti-tamper check and (where possible) the control flow
--      flattening are removed,
--   3. the chunk's *startup* code is run in a restricted sandbox so that every
--      decoder, string table and reconstructed VM prototype becomes a real Lua
--      value,
--   4. string expressions are folded back to literals,
--   5. the register VM's instruction set is recovered from its own dispatch
--      table and the virtualised program is lifted back to Lua.
--
-- Usage:
--   lua deob.lua obfuscated.lua
--   lua deob.lua obfuscated.lua -o out/
--   lua deob.lua obfuscated.lua --stages
--   PROMETHEUS_SRC=/path/to/Prometheus/src lua deob.lua obfuscated.lua

--------------------------------------------------------------------------
-- Module path
--------------------------------------------------------------------------

local function scriptDirectory()
	local source = arg and arg[0]
	if not source then return "." end
	local directory = source:match("^(.*)[/\\][^/\\]*$")
	if not directory or #directory == 0 then return "." end
	return directory
end

local root = scriptDirectory()
package.path = root .. "/?.lua;" .. root .. "/?/init.lua;" .. package.path

if type(unpack) ~= "function" then unpack = table.unpack end

local Bootstrap = require("deob.bootstrap")
local Astutil = require("deob.astutil")
local Evaluate = require("deob.evaluate")
local Sandbox = require("deob.sandbox")
local Strings = require("deob.strings")
local Astir = require("deob.astir")
local Cff = require("deob.cff")
local Ir = require("deob.ir")
local Recognize = require("deob.vm.recognize")
local Lift = require("deob.vm.lift")

--------------------------------------------------------------------------
-- Small utilities
--------------------------------------------------------------------------

local function readFile(path)
	local handle, err = io.open(path, "rb")
	if not handle then return nil, err end
	local content = handle:read("*a")
	handle:close()
	return content
end

local function writeFile(path, content)
	local handle, err = io.open(path, "wb")
	if not handle then return nil, err end
	handle:write(content)
	handle:close()
	return true
end

local function splitPath(path)
	local directory, name = path:match("^(.*)[/\\]([^/\\]*)$")
	if not directory then return ".", path end
	return directory, name
end

local function fileStem(name)
	return (name:gsub("%.[^%.]*$", ""))
end

local function shellAvailable(path)
	local handle = io.open(path, "r")
	if handle then handle:close() return true end
	return false
end

--------------------------------------------------------------------------
-- Pipeline stages
--------------------------------------------------------------------------

-- Remove `return (function(...) <body> end)(...)` wrappers.
local function stripWrapper(api, ast)
	local K = api.AstKind
	local removed = 0
	while true do
		local statements = ast.body.statements
		if #statements ~= 1 then break end
		local statement = statements[1]
		if statement.kind ~= K.ReturnStatement or #statement.args ~= 1 then break end
		local call = statement.args[1]
		if call.kind ~= K.FunctionCallExpression then break end
		if #call.args ~= 1 or call.args[1].kind ~= K.VarargExpression then break end
		local literal = call.base
		if literal.kind ~= K.FunctionLiteralExpression then break end
		if #literal.args ~= 1 or literal.args[1].kind ~= K.VarargExpression then break end
		ast.body = literal.body
		removed = removed + 1
	end
	return removed
end

-- Remove the anti-tamper sanity check: a leading `do ... end` block that both
-- busy-loops forever on failure and validates a `repeat ... until valid` chain.
local function stripAntiTamper(api, Astutil, ast)
	local K = api.AstKind
	local statements = ast.body.statements
	local removed = 0
	local index = 1
	while index <= #statements do
		local statement = statements[index]
		local suspicious = false
		if statement.kind == K.DoStatement then
			local hasBusyLoop, hasValidation = false, false
			Astutil.walk(statement.body, function(node)
				if node.kind == K.WhileStatement then
					local body = node.body
					local always = node.condition.kind == K.BooleanExpression and node.condition.value == true
					if always and #(body.statements or {}) == 0 then hasBusyLoop = true end
				end
				if node.kind == K.RepeatStatement then hasValidation = true end
				return nil
			end)
			suspicious = hasBusyLoop and hasValidation
		end
		if suspicious then
			table.remove(statements, index)
			removed = removed + 1
		else
			index = index + 1
		end
	end
	return removed
end

-- Remove the capture calls the sandbox instrumentation added.
local function stripCaptures(api, Astutil, ast, captureName)
	local K = api.AstKind
	local removed = 0
	Astutil.walk(ast, function(node)
		if node.kind ~= K.Block then return nil end
		local kept = {}
		for _, statement in ipairs(node.statements) do
			local isCapture = statement.kind == K.FunctionCallStatement
				and statement.base.kind == K.GlobalVariableExpression
				and statement.base.name == captureName
			if isCapture then
				removed = removed + 1
			else
				kept[#kept + 1] = statement
			end
		end
		node.statements = kept
		return nil
	end)
	return removed
end

--------------------------------------------------------------------------
-- Prototype discovery
--------------------------------------------------------------------------

local function looksLikePrototype(value)
	if type(value) ~= "table" then return false end
	local fields = 0
	for key in pairs(value) do
		if type(key) ~= "number" then return false end
		fields = fields + 1
	end
	if fields ~= 7 then return false end
	for _, entry in pairs(value) do
		if type(entry) == "table" then
			local first = entry[1]
			if type(first) == "table" and type(first[1]) == "number" then
				return true
			end
		end
	end
	return false
end

local function findPrototypes(captures)
	local candidates = {}
	local seen = {}
	local function visit(value, depth)
		if depth > 4 or type(value) ~= "table" or seen[value] then return end
		seen[value] = true
		if looksLikePrototype(value[1]) and #value >= 1 then
			candidates[#candidates + 1] = value
			return
		end
		local numeric = 0
		for key, entry in pairs(value) do
			if type(key) == "number" then numeric = numeric + 1 end
			if type(entry) == "table" then visit(entry, depth + 1) end
		end
	end
	for _, value in pairs(captures) do visit(value, 1) end
	return candidates[1]
end

--------------------------------------------------------------------------
-- Argument handling
--------------------------------------------------------------------------

local options = {
	stages = false,
	quiet = false,
	steps = nil,
	seconds = nil,
	prometheusSrc = nil,
	output = nil,
	input = nil,
}

local function usage()
	print("usage: lua deob.lua <input.lua> [-o <dir>] [--stages] [--steps N] "
		.. "[--seconds N] [--prometheus-src DIR] [--quiet]")
end

local requestedHelp = false
local argumentError = nil
local index = 1
while index <= #arg do
	local value = arg[index]
	if value == "-o" or value == "--output" then
		index = index + 1
		options.output = arg[index]
	elseif value == "--stages" then
		options.stages = true
	elseif value == "--quiet" then
		options.quiet = true
	elseif value == "--steps" then
		index = index + 1
		options.steps = tonumber(arg[index])
	elseif value == "--seconds" then
		index = index + 1
		options.seconds = tonumber(arg[index])
	elseif value == "--prometheus-src" then
		index = index + 1
		options.prometheusSrc = arg[index]
	elseif value == "-h" or value == "--help" then
		requestedHelp = true
	elseif value:sub(1, 1) == "-" then
		argumentError = "unknown option: " .. value
	else
		options.input = value
	end
	index = index + 1
end

if requestedHelp then
	usage()
	return 0
end
if argumentError then
	print(argumentError)
	usage()
	return 1
end
if not options.input then
	usage()
	return 1
end

local function report(message)
	if not options.quiet then print(message) end
end

--------------------------------------------------------------------------
-- Run
--------------------------------------------------------------------------

local api = Bootstrap.init({ prometheusSrc = options.prometheusSrc })
Astutil.bind(api)

local source, readError = readFile(options.input)
if not source then
	print("could not read " .. options.input .. ": " .. tostring(readError))
	return 1
end

local inputDirectory, inputName = splitPath(options.input)
local outputDirectory = options.output or inputDirectory
local stem = fileStem(inputName)

local function outputPath(suffix)
	return outputDirectory .. "/" .. stem .. suffix
end

report("Prometheus deobfuscator")
report("  prometheus source: " .. api.root)
report("  input:             " .. options.input .. " (" .. #source .. " bytes)")

local ok, ast = pcall(Bootstrap.parse, source, options.input)
if not ok then
	print("parse failed: " .. tostring(ast))
	return 1
end

-- 1. Structural clean-up.
local wrappers = stripWrapper(api, ast)
local antiTamper = stripAntiTamper(api, Astutil, ast)
Astutil.foldConstants(ast)
report(string.format("  wrappers removed:  %d", wrappers))
report(string.format("  anti-tamper:       %s", antiTamper > 0 and "removed" or "not present"))

local cleanedSource = Bootstrap.unparse(ast, true)
if options.stages then writeFile(outputPath(".stage1.clean.lua"), cleanedSource) end

-- 2. Sandboxed execution with lexical instrumentation.
local work = Bootstrap.parse(cleanedSource, "prometheus-deob:work")
local sandboxResult = Sandbox.run(api, Astutil, work, {
	steps = options.steps,
	seconds = options.seconds,
	onSource = options.stages and function(text)
		writeFile(outputPath(".stage2.instrumented.lua"), text)
	end,
})
report(string.format("  sandbox:           %s, %d captured bindings",
	sandboxResult.ok and "completed" or "stopped early (" .. tostring(sandboxResult.error) .. ")",
	sandboxResult.resolved))

local captureStripped = stripCaptures(api, Astutil, work, "__deob_capture__")

-- 3. String and constant recovery using the captured runtime values.
local evaluator = Evaluate.new({
	values = sandboxResult.values,
	isStub = Sandbox.isStub,
})
local recovered, stringStats = Strings.recover(api, Astutil, work, evaluator, {})
work = recovered
report(string.format("  strings folded:    %d (of %d candidates)",
	stringStats.replaced, stringStats.attempts))

Astutil.foldConstants(work)
local stageSource = Bootstrap.unparse(work, true)
writeFile(outputPath(".deobfuscated.lua"), stageSource)
if options.stages then writeFile(outputPath(".stage3.strings.lua"), stageSource) end

-- 4. Register VM recovery and lifting. Every optional stage is guarded: a
-- stage that cannot handle a sample has to degrade, not abort the run.
local okRecognition, recognition = pcall(Recognize.run, api, Astutil, work, Bootstrap, {})
if not okRecognition then
	recognition = { ok = false, reason = "recognition error: " .. tostring(recognition) }
end
local liftedText, disassembly = nil, nil

if recognition.ok then
	report(string.format("  vm dispatch:       %d opcodes, %d matched, %d unmatched",
		recognition.leaves, recognition.matched, #recognition.unmatched))
	if #recognition.unmatched > 0 then
		local parts = {}
		for _, number in ipairs(recognition.unmatched) do
			parts[#parts + 1] = tostring(number)
		end
		report("  unmatched ids:     " .. table.concat(parts, ", "))
	end

	local okPrototypes, prototypes = pcall(findPrototypes, sandboxResult.values)
	if not okPrototypes then
		report("  vm data:           prototype scan failed: " .. tostring(prototypes))
		prototypes = nil
	end
	if prototypes then
		report(string.format("  vm data:           recovered %d prototype table(s)", 1))
		local lifted = Lift.lift(prototypes, recognition.opcodes, recognition.slots)
		if lifted.ok then
			local body = Ir.block()
			body.statements[#body.statements + 1] = Ir.comment(
				"Deobfuscated Prometheus register VM program")
			body.statements[#body.statements + 1] = Ir.comment(string.format(
				"%d opcodes recovered, %d unmatched%s",
				recognition.matched, #recognition.unmatched,
				lifted.fallback and ", state-machine fallback" or ""))
			for _, statement in ipairs(lifted.body.statements) do
				body.statements[#body.statements + 1] = statement
			end
			liftedText = Ir.render(body)
			report(string.format("  lifted:            %d statements (%d registers)",
				Ir.countStatements(body), lifted.registers))
		else
			report("  lifted:            failed: " .. tostring(lifted.reason))
		end
		disassembly = Lift.disassemble(prototypes, recognition.opcodes, recognition.slots, {})
	else
		report("  vm data:           prototypes not found in captured values")
	end
else
	report("  vm dispatch:       not present (" .. tostring(recognition.reason) .. ")")
end

-- 5. Whatever is left: unflatten the container, otherwise translate directly.
local finalText = liftedText
if not finalText then
	local okUnflatten, unflattened, info = pcall(Cff.unflatten, api, Astutil, work, {})
	if not okUnflatten then
		report("  flattening:        error: " .. tostring(unflattened))
		unflattened = nil
	end
	if unflattened then
		local header = Ir.block()
		header.statements[#header.statements + 1] = Ir.comment(
			"Deobfuscated Prometheus output (control flow flattening removed)")
		for _, statement in ipairs(unflattened.statements) do
			header.statements[#header.statements + 1] = statement
		end
		finalText = Ir.render(header)
		report(string.format("  flattening:        removed (%d blocks%s)",
			info and info.blocks or 0, info and info.fallback and ", fallback used" or ""))
	else
		local astir = Astir.new(api)
		local body = astir:block(work.body)
		local header = Ir.block()
		header.statements[#header.statements + 1] = Ir.comment(
			"Deobfuscated Prometheus output (structure kept as-is)")
		for _, statement in ipairs(body.statements) do
			header.statements[#header.statements + 1] = statement
		end
		finalText = Ir.render(header)
		report("  flattening:        not detected, emitted as-is")
	end
end

writeFile(outputPath(".deob.lua"), finalText)
if disassembly then writeFile(outputPath(".dis.txt"), disassembly) end

report("")
report("wrote:")
report("  " .. outputPath(".deob.lua") .. "    (readable deobfuscated source)")
if disassembly then report("  " .. outputPath(".dis.txt") .. "    (VM disassembly)") end
report("  " .. outputPath(".deobfuscated.lua") .. " (intermediate, native code kept)")
if options.stages then
	report("  " .. outputPath(".stage2.instrumented.lua") .. " (sandbox form)")
	report("  " .. outputPath(".stage3.strings.lua") .. " (after string recovery)")
end

return 0

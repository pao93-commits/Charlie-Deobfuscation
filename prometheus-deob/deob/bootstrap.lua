-- bootstrap.lua
--
-- Locates the Prometheus source tree and loads the modules this tool reuses
-- (parser, unparser, AST definitions, visitor, enums, source records).
--
-- The deobfuscator deliberately reuses Prometheus's own parser and unparser:
-- they are the only Lua 5.1/LuaU frontend that is guaranteed to accept the
-- output Prometheus produces, so every stage can work on a real AST instead of
-- on text.

local Bootstrap = {}

local candidates = {}
local loaded = nil

local function fileExists(path)
	local handle = io.open(path, "r")
	if not handle then return false end
	handle:close()
	return true
end

local function scriptDirectory()
	local source = arg and arg[0]
	if not source then return "." end
	local dir = source:match("^(.*)[/\\][^/\\]*$")
	if not dir or #dir == 0 then return "." end
	return dir
end

-- Collect plausible locations for the Prometheus checkout. The tool is expected
-- to sit next to it (the Charlie-Deobfuscation project ships both repositories
-- side by side) but PROMETHEUS_SRC always wins.
local function collectCandidates()
	local dir = scriptDirectory()
	local explicit = os.getenv("PROMETHEUS_SRC")
	if explicit then candidates[#candidates + 1] = explicit end
	local relatives = {
		dir .. "/../Prometheus/src",
		dir .. "/../../Prometheus/src",
		dir .. "/../../../Prometheus/src",
		dir .. "/../../../../Prometheus/src",
		dir .. "/../src",
		dir .. "/src",
		"./Prometheus/src",
		"../Prometheus/src",
		"../../Prometheus/src",
		"./src",
		"../src",
	}
	for _, relative in ipairs(relatives) do candidates[#candidates + 1] = relative end
	return candidates
end

local REQUIRED = {
	"prometheus.ast",
	"prometheus.parser",
	"prometheus.unparser",
	"prometheus.enums",
	"prometheus.source",
	"prometheus.util",
	"prometheus.visitast",
}

local function tryLoad(root)
	local probe = root .. "/prometheus/parser.lua"
	if not fileExists(probe) then return nil, "no src/prometheus/parser.lua" end
	local previous = package.path
	package.path = root .. "/?.lua;" .. root .. "/?/init.lua;" .. package.path
	local ok, err = pcall(function()
		for _, name in ipairs(REQUIRED) do
			local wanted, reason = pcall(require, name)
			if not wanted then error(name .. ": " .. tostring(reason), 0) end
		end
	end)
	if not ok then
		package.path = previous
		return nil, tostring(err)
	end
	return root
end

-- Load and return the Prometheus API surface used by the passes.
function Bootstrap.init(options)
	if loaded then return loaded end
	options = options or {}
	local explicit = options.prometheusSrc or os.getenv("PROMETHEUS_SRC")
	local roots = {}
	if explicit then roots[#roots + 1] = explicit end
	for _, candidate in ipairs(collectCandidates()) do roots[#roots + 1] = candidate end

	local reasons = {}
	local root = nil
	for _, candidate in ipairs(roots) do
		local found, reason = tryLoad(candidate)
		if found then
			root = found
			break
		else
			reasons[#reasons + 1] = candidate .. " (" .. tostring(reason) .. ")"
		end
	end
	if not root then
		error("Could not find the Prometheus source tree.\n"
			.. "Looked in:\n  " .. table.concat(reasons, "\n  ") .. "\n"
			.. "Set PROMETHEUS_SRC to the 'src' directory of your Prometheus clone, "
			.. "e.g. PROMETHEUS_SRC=~/Prometheus/src", 0)
	end

	local Ast = require("prometheus.ast")
	local Parser = require("prometheus.parser")
	local Unparser = require("prometheus.unparser")
	local Enums = require("prometheus.enums")
	local Source = require("prometheus.source")
	local Util = require("prometheus.util")
	local visitast = require("prometheus.visitast")

	-- The symbol-bound AST (LocalSymbol and friends) is what every pass relies
	-- on. Older Prometheus revisions used a scope/id AST with the same file
	-- names but no LocalSymbol constructor.
	if type(Ast.LocalSymbol) ~= "function" then
		error("The Prometheus checkout at '" .. root .. "' is too old: its AST has no "
			.. "LocalSymbol constructor. This tool targets the symbol-bound AST "
			.. "(Prometheus master / v0.4 and later). Update the checkout.", 0)
	end

	loaded = {
		root = root,
		Ast = Ast,
		AstKind = Ast.AstKind,
		Parser = Parser,
		Unparser = Unparser,
		Enums = Enums,
		Source = Source,
		Util = Util,
		visitast = visitast,
	}
	return loaded
end

function Bootstrap.parse(code, label)
	local api = Bootstrap.init()
	local parser = api.Parser:new({ LuaVersion = api.Enums.LuaVersion.Lua51 })
	return parser:parse(code, api.Source.internal(label or "input", code))
end

function Bootstrap.parseLuaU(code, label)
	local api = Bootstrap.init()
	local parser = api.Parser:new({ LuaVersion = api.Enums.LuaVersion.LuaU })
	return parser:parse(code, api.Source.internal(label or "input", code))
end

function Bootstrap.unparse(ast, pretty)
	local api = Bootstrap.init()
	local unparser = api.Unparser:new({
		LuaVersion = api.Enums.LuaVersion.Lua51,
		PrettyPrint = pretty ~= false,
	})
	return unparser:unparse(ast)
end

return Bootstrap

-- DEVIRTUALIZED PROGRAM (extracted from the Luraph v15.x VM chunk)
-- sample: loadstring2
-- source: chunk 2271173B = VM machinery/dropped 62 fun entries
--         + 11 program closures (kept below)
-- VM slot tables (ctx[N]) resolve to the obfuscator runtime cells;
-- identities documented in the sibling _manifest.json

-- program function 1: slot [3] (VirtualInput, VirtualUser)
local function prog1(S,S,S,S,S,S,S)
    return function(args)
        local ctx=args[1];
        local state=args[2];
        return function(args,res,...)
            if not(ctx())then
                if res=="VirtualInputManager"then
                    return nil;elseif res=="VirtualUser"then
                    return nil;
                end;
            end;
            local ctx=state[4][state[6]];
            return ctx(args,res,...);
        end;
    end;
end

-- program function 2: slot [121] (math.rad, math.max, flag()
local function prog2(S,S,S,S,S)
    return function(res,res,res,ctx,ctx)
        local ctx=res[1];
        return function(res,out)
            local state,A,r=ctx.flag("TopSpeed",110),math.rad(ctx.flag("SteerDegreesPerSecond",140))*(out or 1),1-ctx.flag("HighSpeedSteerScale",0.55);
            out=A*res;
            local args=out/(1+out*r/state);
            args=if args>=state then A*(1-r)*res else args;
            A=ctx.TurnScale or 1;
            return math.max(args*math.max(0.93-0.04*(A-1),0.85),25);
        end;
    end;
end

-- program function 3: slot [8906] (Vector3, CFrame, os.clock, AssemblyLinear)
local function prog3(S,S,S,S,S,S,S)
    return function(res,ctx)
        local ctx=res[1];
        local state=res[2];
        local args=res[3];
        return function()
            local res=ctx.isOn("RedLightBypass");
            if if res then not state.active()else not res then
                state.RedSeenAt=nil;
                state.release();
                return;
            end;
            if state.RedSeenAt==nil then
                state.RedSeenAt=os.clock();
                state.Window=state.moveWindow();
            end;
            if os.clock()-state.RedSeenAt<state.Window then
                return;
            end;
            local ctx=args.root();
            if not ctx then
                return;
            end;
            res=state.Frozen;
            if if res then state.Root~=ctx else not res then
                state.release();
                state.Frozen=true;
                state.Root=ctx;
                state.Pin=ctx.CFrame;
                state.WasAnchored=ctx.Anchored;
            end;
            pcall(function()
                ctx.AssemblyLinearVelocity=Vector3.zero;
                ctx.AssemblyAngularVelocity=Vector3.zero;
                ctx.CFrame=state.Pin;
                ctx.Anchored=true;
            end);
        end;
    end;
end

-- program function 4: slot [110] (task.wait, :GetDescendants, pcall)
local function prog4(S,S,S,S,S,S)
    return function(item,item)
        local ctx=item[1];
        local state=item[2];
        local args=item[3];
        local res=item[4];
        return function(item)
            local out=ctx:GetDescendants();
            for ctx,L in state(out)do
                if args.LowGeneration~=item then
                    return;elseif not(res.alive())then
                    return;
                end;
                pcall(args.lowerInstance,L);
                if ctx%400==0 then
                    task.wait();
                end;
            end;
        end;
    end;
end

-- program function 5: slot [6] (pcall)
local function prog5(S,S,S,S)
    return function(state,ctx,ctx)
        local ctx=state[1];
        return function()
            if type(getallthreads)~="function"then
                return;elseif type(isourthread)~="function"then
                return;elseif type(getscriptfromthread)~="function"then
                return;
            end;
            local state,X=pcall(getallthreads);
            if state then
                if type(X)~="table"then
                    return;
                end;
            else
                return;
            end;
            for args,A in ctx(X)do
                args,state=pcall(isourthread,A);
                if args then
                    if not state then
                        if type(A)=="thread"then
                            if coroutine.status(A)~="dead"then
                                local state,ctx=pcall(getscriptfromthread,A);
                                if state then
                                    if ctx==nil then
                                        pcall(coroutine.close,A);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end

-- program function 6: slot [1438] (:FindFirstChild, Humanoid)
local function prog6(S,S,S,S)
    return function(state,ctx)
        local ctx=state[1];
        return function()
            local state=ctx();
            if not(state)then
                return nil;
            end;
            return state:FindFirstChildOfClass("Humanoid");
        end;
    end;
end

-- program function 7: slot [11] (Enum.)
local function prog7(S,S,S,S,S)
    return function(state,state,state,state,ctx)
        local ctx=state[1];
        return function(state)
            if ctx.LowOriginals[state]then
                return;
            end;
            if state:IsA("BasePart")then
                ctx.LowOriginals[state]={Material=state.Material,Reflectance=state.Reflectance,CastShadow=state.CastShadow};
                state.Material=Enum.Material.SmoothPlastic;
                state.Reflectance=0;
                state.CastShadow=false;elseif state:IsA("Decal")or state:IsA("Texture")then
                ctx.LowOriginals[state]={Transparency=state.Transparency};
                state.Transparency=1;elseif ctx.EffectClasses[state.ClassName]then
                ctx.LowOriginals[state]={Enabled=state.Enabled};
                state.Enabled=false;
            end;
        end;
    end;
end

-- program function 8: slot [26] (:GetDescendants, Character, isOn()
local function prog8(S,C,C,C,C,C)
    return function(item)
        local ctx=item[1];
        local state=item[2];
        local args=item[3];
        local res=item[4];
        local out=item[5];
        return function()
            local item=ctx.Character;
            local ctx=(if item then not(state.isOn("NoClip")or args.autoNoClip())else not item)or res.Race and res.Race.reserved();
            if ctx then
                if next(args.NoClipParts)~=nil then
                    args.restoreNoClip();
                end;
                return;
            end;
            ctx=S[12](item:GetDescendants());
            for item,item in out(S:xZ(ctx))do
                if item:IsA("BasePart")then
                    if item.CanCollide then
                        args.NoClipParts[item]=true;
                        item.CanCollide=false;
                    end;
                end;
            end;
        end;
    end;
end

-- program function 9: slot [119] (os.clock, math.max, :GetChildren, :FindFirstChild)
local function prog9(S,S,S,S,S)
    return function(acc,acc)
        local ctx=acc[1];
        local state=acc[2];
        local args=acc[3];
        local res=acc[4];
        local out=acc[5];
        local item=acc[6];
        return function(acc,fn,key)
            local obj={};
            local part,q=ctx.IgnoreStuns==true and ctx.MountPatched==true,key.AssemblyLinearVelocity.Magnitude;
            local val=math.max(160,q*0.9);
            local function f(Y,e,m)
                if(Y-key.Position).Magnitude>val then
                    return;
                end;
                local key,T=acc:Project(Y,fn,10,val);
                if T>22 then
                    return;
                end;
                local fn,val,T=acc:FrameAt(key),table.insert,{Distance=key};
                T.Side,T.Clearance,T.Kind=(Y-fn.Position):Dot(fn.RightVector),e,m;
                val(obj,T);
            end;
            if not(part)then
                local acc=ctx.Splats or{};
                for fn,key in state(acc)do
                    if os.clock()-key.At>46 then
                        ctx.Splats[fn]=nil;
                    else
                        f(key.Position,10,"Egg");
                    end;
                end;
                acc=ctx.krakenMarks;
                for fn,fn in args(acc())do
                    f(fn.Position,fn.Size.Y*0.5+3,"Kraken");
                end;
                acc=ctx.Drillas or{};
                for fn,key in state(acc)do
                    if os.clock()>key.Until then
                        ctx.Drillas[fn]=nil;
                    else
                        f(key.Position,12,"Drilla");
                    end;
                end;
            end;
            local acc=res.Character;
            part=ctx.mountRace();
            local function ctx(state)
                if state then
                    if state:IsA("BasePart")then
                        if not(acc and(state:IsDescendantOf(acc)))then
                            if state.AssemblyLinearVelocity.Magnitude<q-5 then
                                f(state.Position,8,"Racer");
                            end;
                        end;
                    end;
                end;
            end;
            local acc=part and part.MountTag or"RaceMount";
            for state,state in args(out:GetTagged(acc))do
                ctx(state:IsA("BasePart")and state or state:FindFirstChild("Hitbox")or state:IsA("Model")and state.PrimaryPart or nil);
            end;
            part=item:FindFirstChild("RaceBots");
            acc=part and part:GetChildren()or{};
            for state,state in args(acc)do
                if state:IsA("Model")then
                    ctx(state.PrimaryPart or state:FindFirstChild("HumanoidRootPart"));
                end;
            end;
            return obj;
        end;
    end;
end

-- program function 10: slot [44] (Vector3, math.min, AssemblyLinear, rawget)
local function prog10(S,S,S,S,S,S)
    return function(out,out,ctx,ctx)
        local ctx=out[1];
        local state=out[2];
        return function(out,item)
            local args=rawget(out,"Rig");
            local res,L=type(args)=="table"and args.Root or nil,tonumber(rawget(out,"AirSeconds"))or 0;
            if ctx.Driving then
                if ctx.BoostScale==nil then
                    return;elseif typeof(res)~="Instance"then
                    return;elseif type(item)~="number"then
                    return;elseif L<=0 then
                    return;elseif L>1.5 then
                    return;elseif rawget(out,"Grounded")==true then
                    return;elseif rawget(out,"Launched")==true then
                    return;elseif rawget(out,"StickMinRatio")~=nil then
                    return;elseif type(out.IsHeld)=="function"then
                    if out:IsHeld()then
                        return;
                    end;
                end;
            else
                return;
            end;
            res.AssemblyLinearVelocity=res.AssemblyLinearVelocity-Vector3.new(0,state.Gravity*2*math.min(item,0.03333333333333333),0);
        end;
    end;
end

-- program function 11: slot [62] (math.min, flag()
local function prog11(S,S,S,S,S,S)
    return function(res,ctx)
        local ctx=res[1];
        local state=res[2];
        return function(res,...)
            local args,A=ctx(res,...),state.BoostScale;
            if A==nil then
                return args;
            end;
            local res,ctx,r=math.min,args*A,state.safeSpeed()/state.flag("TopSpeed",110);
            return res(ctx,r);
        end;
    end;
end

return {prog1, prog2, prog3, prog4, prog5, prog6, prog7, prog8, prog9, prog10, prog11}

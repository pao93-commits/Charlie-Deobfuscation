local function hookNamecall(...)
    local ctx={...};
    local temp1=getnamecallmethod();
    if temp1=="InvokeServer"or temp1=='FireServer'then
        if _G.Aimbot then
            local const0=tostring(ctx[2]);
            local temp1=const0:sub(-1.0);
            if temp1=='Z'or temp1=='X'or temp1=="C"or temp1=="V"or temp1=='F'or temp1=="E"or temp1=="B"then
                for const0,temp1 in pairs(ctx[3])do
                    if getgenv().Mob~=nil then
                        if typeof(temp1)=="CFrame"then
                            ctx[3][const0]=getgenv().Mob.CFrame;elseif typeof(temp1)=='Vector3'then
                            ctx[3][const0]=getgenv().Mob.Position;
                        end;
                    end;
                end;
            end;
        end;
        return const0[2][const0[1]](unpack(ctx));
    end;
    return const0[2][const0[1]](...);
end

local function programFunction2()
    if const0[2][const0[1]]and playerRef.Character and playerRef.Character:FindFirstChild("Head")then
        if _G.MOB then
            pcall(const2,_G.MOB);
        end;
    end;
end

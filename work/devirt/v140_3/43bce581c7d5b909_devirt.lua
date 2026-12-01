local function hookNamecall(...)
    local ctx={...};
    local temp1=getnamecallmethod();
    if temp1_2=="InvokeServer"or temp1_3=='FireServer'then
        if _G.Aimbot then
            local const0=tostring(ctx[2]);
            local temp1_4=const0:sub(-1.0);
            if temp1_5=='Z'or temp1_6=='X'or temp1_7=="C"or temp1_8=="V"or temp1_9=='F'or temp1_10=="E"or temp1_11=="B"then
                for const0,temp1_12 in pairs(ctx[3])do
                    if getgenv().Mob~=nil then
                        if typeof(temp1_13)=="CFrame"then
                            ctx[3][const0]=getgenv().Mob.CFrame;elseif typeof(temp1_14)=='Vector3'then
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

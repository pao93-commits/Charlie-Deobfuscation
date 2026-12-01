local function hookNamecall(...)
    local ctx={...};
    local temp1=getnamecallmethod();
    if temp1_2=='InvokeServer'then
        if _G.Aimbot then
            local constRef=tostring(ctx[2]);
            local temp1_3=constRef:sub(-1.0);
            if temp1_4=='Z'or temp1_5=="X"or temp1_6=='C'or temp1_7=="V"or temp1_8=="F"or temp1_9=='E'or temp1_10=="B"then
                for constRef,temp1_11 in pairs(ctx[3])do
                    if _G.MobData~=nil and _G.MobData.CFrame~=nil then
                        if typeof(temp1_12)=='CFrame'then
                            ctx[3][constRef]=_G.MobData.CFrame;
                        end;
                    end;
                end;
            end;
        end;
        return constRef[1][constRef[2]](unpack(ctx));
    end;
    return constRef[1][constRef[2]](...);
end

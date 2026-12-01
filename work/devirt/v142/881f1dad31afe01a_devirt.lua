local function hookNamecall(...)
    local ctx={...};
    local temp1=getnamecallmethod();
    if temp1=='InvokeServer'then
        if _G.Aimbot then
            local targetRef=tostring(ctx[2]);
            local temp1=targetRef:sub(-1.0);
            if temp1=='Z'or temp1=="X"or temp1=='C'or temp1=="V"or temp1=="F"or temp1=='E'or temp1=="B"then
                for targetRef,temp1 in pairs(ctx[3])do
                    if _G.MobData~=nil and _G.MobData.CFrame~=nil then
                        if typeof(temp1)=='CFrame'then
                            ctx[3][targetRef]=_G.MobData.CFrame;
                        end;
                    end;
                end;
            end;
        end;
        return targetRef[1][targetRef[2]](unpack(ctx));
    end;
    return targetRef[1][targetRef[2]](...);
end

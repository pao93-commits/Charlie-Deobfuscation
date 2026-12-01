local function programFunction1(ctx,var1)
    if constRef[1][constRef[2]]then
        local constRef1=constRef[1][constRef[2]](ctx,temp1);
        if constRef1 then
            return constRef1;
        end;
    end;
    return constRef1[1][constRef1[2]](ctx,temp1_2);
end

local function programFunction2(ctx,...)
    local temp1=const0[const1];
    if temp1_2 and constRef2[1][constRef2[2]]then
        local const0={...};
        local constRef=const3();
        constRef2[1][constRef2[2]](ctx,constRef,const0);
    end;
    return constRef[1][constRef[2]](ctx,...);
end

local function programFunction3(ctx,var2)
    local temp1=const0;
    local const0=const1;
    return temp1_2(ctx,temp2,const0);
end

local function programFunction4(ctx,var2)
    local temp1=const0;
    local const0=const1;
    return temp1_2(ctx,temp2,const0);
end

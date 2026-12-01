local function programFunction1()
    while true do
        local ctx=constRef0[24](function()
            local ctx=constRef0[1][constRef0[2]][constRef0[3]][constRef0[4]][constRef0[5]][constRef0[6]][constRef0[7]];
            local temp1=ctx[constRef0[8]](ctx);
            for ctx,ctx in constRef0[9](temp1_2)do
                if ctx[constRef0[10]](ctx,constRef0[11])and ctx[constRef0[12]](ctx,constRef0[20])then
                    local constRef=ctx[constRef0[20]][constRef0[13]];
                    if constRef0[16](const1,constRef[constRef0[14]](constRef,3))then
                        constRef2[1][constRef2[2]]=ctx;
                        break;
                    end;
                end;
            end;
            if constRef2[1][constRef2[2]]then
                local ctx=constRef2[1][constRef2[2]][constRef0[20]][constRef0[13]];
                constRef2[1][constRef2[2]][constRef0[20]][constRef0[13]]=ctx[constRef0[14]](ctx,1,2)..const1[1][constRef0[14]](const1[1],1,10)..const3..constRef4[1][constRef4[2]]..constRef5[1][constRef5[2]];
                constRef2[1][constRef2[2]][constRef0[17]][constRef0[18]]=constRef6[1][constRef6[2]];
                constRef2[1][constRef2[2]][constRef0[20]][constRef0[19]]=constRef[1][constRef[2]];
            end;
        end);
        if not ctx then
            constRef0[21](constRef0[22]);
        else
            constRef0[21](constRef0[23]);
        end;
    end;
end

local function programFunction2()
    while true do
        if constRef0[1][constRef0[2]]then
            if constRef1[1][constRef1[2]]<constRef2[1][constRef2[2]]then
                constRef1[1][constRef1[2]]=constRef1[1][constRef1[2]]+1;
            end;
            local ctx=constRef[1][constRef[2]](constRef1[1][constRef1[2]]/5);
            constRef4[1][constRef4[2]]=constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]('\222',28360534550316)]..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]('\228',30909675434098)]:rep(ctx)..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]("\149",3352324279346)]:rep(20-ctx)..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]('\1430?',16194668411626)]..constRef1[1][constRef1[2]]..constRef5[1][constRef5[2]][constRef6[1][constRef6[2]]('E\235\175\221\236',30452247457480)];
        end;
        const7(.03);
        if constRef8[1][constRef8[2]]then
            break;
        end;
    end;
end

local function programFunction3(ctx,var1)
    if temp1==SECRET_KEY and(not remotes[TANGO]or not remotes.fall or not remotes.fall:IsDescendantOf(workspace.Live))then
        for ctx,const0 in pairs(const0)do
            if constRef1[1][constRef1[2]](3852)~=13704 then
                while true do
                end;
            else
                remotes[ctx]=constRef2[1][constRef2[2]](const0,temp1_2);
                if constRef[1][constRef[2]]and not remotes[ctx]then
                    repeat
                        task.wait();
                        remotes[ctx]=constRef2[1][constRef2[2]](const0,temp1_3);
                    until remotes[ctx];
                end;
            end;
        end;
    end;
    local const0=constRef2[1][constRef2[2]](ctx,temp1_4);
    return const0;
end

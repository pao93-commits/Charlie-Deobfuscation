-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 3ca3d2c503d10f02
-- source: deob chunk 1406400B = VM machinery (dropped) + 2 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files
-- VM dispatch keys: see work/devirt/3ca3d2c503d10f02/3ca3d2c503d10f02_structure.json

-- program function 1: program function
local function prog1(ctx)
    local cell3=ctx[3];
    local cell6=ctx[6];
    local cell7=ctx[7];
    local cell0=ctx[0];
    local cell1=ctx[1];
    local cell4=ctx[4];
    local cell2=ctx[2];
    local cell5=ctx[5];
    return function()
        while true do
            local ctx=cell0[24](function()
                local ctx=cell0[1][cell0[2]][cell0[3]][cell0[4]][cell0[5]][cell0[6]][cell0[7]];
                local var1=ctx[cell0[8]](ctx);
                for ctx,ctx in cell0[9](var1)do
                    if ctx[cell0[10]](ctx,cell0[11])and ctx[cell0[12]](ctx,cell0[20])then
                        local cell3=ctx[cell0[20]][cell0[13]];
                        if cell0[16](cell1,cell3[cell0[14]](cell3,3))then
                            cell2[1][cell2[2]]=ctx;
                            break;
                        end;
                    end;
                end;
                if cell2[1][cell2[2]]then
                    local ctx=cell2[1][cell2[2]][cell0[20]][cell0[13]];
                    cell2[1][cell2[2]][cell0[20]][cell0[13]]=ctx[cell0[14]](ctx,1,2)..cell1[1][cell0[14]](cell1[1],1,10)..cell3..cell4[1][cell4[2]]..cell5[1][cell5[2]];
                    cell2[1][cell2[2]][cell0[17]][cell0[18]]=cell6[1][cell6[2]];
                    cell2[1][cell2[2]][cell0[20]][cell0[19]]=cell7[1][cell7[2]];
                end;
            end);
            if not ctx then
                cell0[21](cell0[22]);
            else
                cell0[21](cell0[23]);
            end;
        end;
    end;
end

-- program function 2: program function
local function prog2(ctx)
    local cell5=ctx[5];
    local cell8=ctx[8];
    local cell1=ctx[1];
    local cell7=ctx[7];
    local cell2=ctx[2];
    local cell6=ctx[6];
    local cell3=ctx[3];
    local cell4=ctx[4];
    local cell0=ctx[0];
    return function()
        while true do
            if cell0[1][cell0[2]]then
                if cell1[1][cell1[2]]<cell2[1][cell2[2]]then
                    cell1[1][cell1[2]]=cell1[1][cell1[2]]+1;
                end;
                local ctx=cell3[1][cell3[2]](cell1[1][cell1[2]]/5);
                cell4[1][cell4[2]]=cell5[1][cell5[2]][cell6[1][cell6[2]]('\222',28360534550316)]..cell5[1][cell5[2]][cell6[1][cell6[2]]('\228',30909675434098)]:rep(ctx)..cell5[1][cell5[2]][cell6[1][cell6[2]]('\149',3352324279346)]:rep(20-ctx)..cell5[1][cell5[2]][cell6[1][cell6[2]]('\1430?',16194668411626)]..cell1[1][cell1[2]]..cell5[1][cell5[2]][cell6[1][cell6[2]]('E\235\175\221\236',30452247457480)];
            end;
            cell7(.03);
            if cell8[1][cell8[2]]then
                break;
            end;
        end;
    end;
end

return {prog1, prog2}

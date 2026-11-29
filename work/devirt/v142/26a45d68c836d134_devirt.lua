-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 26a45d68c836d134
-- source: deob chunk 34547B = VM machinery (dropped) + 4 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files

-- program function 1: program function
local function prog1(ctx)
    local cell0=ctx[0];
    local cell1=ctx[1];
    return function(ctx,var1)
        if cell0[1][cell0[2]]then
            local cell1=cell0[1][cell0[2]](ctx,var1);
            if cell1 then
                return cell1;
            end;
        end;
        return cell1[1][cell1[2]](ctx,var1);
    end;
end

-- program function 2: program function
local function prog2(ctx)
    local cell3=ctx[3];
    local cell0=ctx[0];
    local cell4=ctx[4];
    local cell2=ctx[2];
    local cell1=ctx[1];
    return function(ctx,...)
        local var1=cell0[cell1];
        if var1 and cell2[1][cell2[2]]then
            local cell0={...};
            local cell4=cell3();
            cell2[1][cell2[2]](ctx,cell4,cell0);
        end;
        return cell4[1][cell4[2]](ctx,...);
    end;
end

-- program function 3: program function
local function prog3(ctx)
    local cell1=ctx[1];
    local cell0=ctx[0];
    return function(ctx,var2)
        local var1=cell0;
        local cell0=cell1;
        return var1(ctx,var2,cell0);
    end;
end

-- program function 4: program function
local function prog4(ctx)
    local cell0=ctx[0];
    local cell1=ctx[1];
    return function(ctx,var2)
        local var1=cell0;
        local cell0=cell1;
        return var1(ctx,var2,cell0);
    end;
end

return {prog1, prog2, prog3, prog4}

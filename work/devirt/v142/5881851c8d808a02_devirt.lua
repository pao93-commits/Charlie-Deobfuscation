-- DEVIRTUALIZED PROGRAM (extracted from the Luraph chain VM)
-- sample: 5881851c8d808a02
-- source: deob chunk 233638B = VM machinery (dropped) + 1 program closures (kept, below)
-- runtime cells (ctx[0..7]) are VM-built tables; identity evidence:
--   work/devirt/*/  ctxdump + structure files

-- program function 1: program function
local function prog1(ctx)
    local cell2=ctx[2];
    local cell3=ctx[3];
    local cell9=ctx[9];
    local cell8=ctx[8];
    local cell5=ctx[5];
    local cell6=ctx[6];
    local cell10=ctx[10];
    local cell0=ctx[0];
    local cell7=ctx[7];
    local cell4=ctx[4];
    local cell1=ctx[1];
    local cell11=ctx[11];
    return function()
        if cell0.Unloaded then
            return cell1[2][cell1[1]]:Disconnect();
        else
            local ctx=tick()-cell2;
            local cell2=cell3:RemoveFormat(cell4.Main.Top.Coins.Amount.Text);
            local cell0=cell3:GetStatsLeader("Rolls").Value;
            local cell4=cell3:GetStatsLeader('Best Roll').Value;
            local cell1=cell2-cell5;
            local cell5=cell0-cell6;
            local cell6=cell4-cell7;
            cell8:SetDesc("\x0A > Elapsed : "..(cell3:Format_Time(math.floor(ctx))or"N/A").."\n > FPS : "..(cell9:GetRealPhysicsFPS()or'N/A')..'\u{0A} > Level : '..(cell10:GetAttribute('Level')or"N/A").."\n > Rolls : "..(cell3:FormatNumber(cell0)or"N/A")..'\x0A > Best Roll : '..(cell3:FormatNumber(cell4)or'N/A')..'\n > Coins : '..(cell3:FormatNumber(cell2)or'N/A'));
            cell11:SetDesc('\n > Earned Coins : '..(cell3:FormatNumber(cell1)or'N/A').."\n > Earned Rolls : "..(cell3:FormatNumber(cell5)or'N/A').."\x0A > Earned Best Roll : "..(cell3:FormatNumber(cell6)or'N/A'));
        end;
    end;
end

return {prog1}

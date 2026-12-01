local function programFunction1()
    if const0.Unloaded then
        return const1[2][const1[1]]:Disconnect();
    else
        local ctx=tick()-const2;
        local const2=const3:RemoveFormat(const4.Main.Top.Coins.Amount.Text);
        local const0=const3:GetStatsLeader("Rolls").Value;
        local const4=const3:GetStatsLeader('Best Roll').Value;
        local const1=const2-const5;
        local const5=const0-const6;
        local const6=const4-const7;
        const8:SetDesc("\x0A > Elapsed : "..(const3:Format_Time(math.floor(ctx))or"N/A").."\n > FPS : "..(const9:GetRealPhysicsFPS()or'N/A')..'\u{0A} > Level : '..(const10:GetAttribute('Level')or"N/A").."\n > Rolls : "..(const3:FormatNumber(const0)or"N/A")..'\x0A > Best Roll : '..(const3:FormatNumber(const4)or'N/A')..'\n > Coins : '..(const3:FormatNumber(const2)or'N/A'));
        const11:SetDesc('\n > Earned Coins : '..(const3:FormatNumber(const1)or'N/A').."\n > Earned Rolls : "..(const3:FormatNumber(const5)or'N/A').."\x0A > Earned Best Roll : "..(const3:FormatNumber(const6)or'N/A'));
    end;
end


local function prog1(ctx)
    local cell0=ctx[0];
    return function()
        local ctx=game:GetService('Players');
        local var1=ctx.LocalPlayer;
        local ctx=var1.PlayerScripts.Modules.ClientReplicatedClasses;
        local var1=require(ctx.ClientFighter.ClientItem);
        local ctx=var1.Input;
        cell0[1][cell0[2]]=hookfunction(ctx,function(...)
            local ctx={...};
            if type(ctx[1])=='table'then
                ctx[1].Info.ShootRecoil=0;
                ctx[1].Info.ShootSpread=0;
                ctx[1].Info.ProjectileSpeed=99999999;
                ctx[1].Info.ShootCooldown=0;
                ctx[1].Info.QuickShotCooldown=0;
                ctx[1].Info.Aimspeed=99999999;
            end;
            return cell0[1][cell0[2]](...);
        end);
    end;
end

return {prog1}

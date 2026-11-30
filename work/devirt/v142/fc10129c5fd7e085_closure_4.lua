function(o)local Z=o[1];local k=o[0];return function()while Settings.Items.AutoEnchant do k[2][k[1]].HumanoidRootPart.CFrame=Z;task.wait(0.25);end;end;end

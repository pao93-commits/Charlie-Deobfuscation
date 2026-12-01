local function spawnTask()
    task.spawn(function()
        while wait()do
            if setscriptable then
                setscriptable(const0,'SimulationRadius',true);
            end;
            if sethiddenproperty then
                sethiddenproperty(const0,'SimulationRadius',math.huge);
            end;
        end;
    end);
end

function(o)local Z=o[0];return function(o)task.wait();if o and o.Name=='bobber'then Z:ClearESP("Bobber");Z:ESP(o,Settings.Visuals.BobberVisualsColor,"Bobber");end;end;end

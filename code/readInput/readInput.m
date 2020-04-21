function system = readInput(system)
    % Main reading function. Calls other subfunctions to read user info on
    % control (type of solver, time step ...), geometry (mesh info), ...
    
    system = readControl(system);
    system = readGeometry(system);
end

function system = readInput(system)
    % Main reading function. Calls other subfunctions to read user info on
    % control (type of solver, time step ...), geometry (mesh info), ...
    
    % Reads control and geometry user fino
    system = readControl(system);
    system = readGeometry(system);
    
    % Constructs variables fields with initial conditions
    system = initialConditions(system);
end

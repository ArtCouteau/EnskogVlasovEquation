function system = initialize(system)
    % Main reading function. Calls other subfunctions to read user info on
    % control (type of solver, time step ...), geometry (mesh info), ...
    
    % Reads control and geometry user fino
    system = readControl(system);
    system = readGeometry(system);
    
    % Constructs variables fields with initial conditions
    system = initialConditions(system);
    
    % Overwrite initial fields with info specified in setFields (optional)
    if (system.input.control.info.functions.setFields)
        displayMessage(system, 'Running setFields')
        system = assignSetFields(system);
        displayMessage(system, 'Finished running setFields')
    end
end

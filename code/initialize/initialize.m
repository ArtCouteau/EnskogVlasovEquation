function system = initialize(system)
    % Initialize the solver by reading user input
    
    % Reads control, geometry and constants files
    system = readControl(system);
    system = readGeometry(system);
    system = readConstants(system);
    
    % Constructs variables fields with initial conditions
    system = initialConditions(system);
    
    % Overwrite initial fields with info specified in setFields (optional)
    if (system.input.control.info.functions.setFields)
        displayMessage(system, 'Running setFields')
        system = assignSetFields(system);
        displayMessage(system, 'Finished running setFields')
    end
    
    % Generate system of equation
    system = generateSolver(system);
end

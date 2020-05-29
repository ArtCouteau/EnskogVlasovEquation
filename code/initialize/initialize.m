function system = initialize(system)
    % Initialize the solver by reading user input
    
    % Reads control, geometry and constants files
    system = readControl(system);
    system = readGeometry(system);
    system = readConstants(system);
    
    % Create output directory or clean it
    if (~exist(['system\output\' system.input.control.info.outputName], 'dir'))
        mkdir(['system\output\' system.input.control.info.outputName])
    elseif (numel(dir(['system\output\' system.input.control.info.outputName])) > 2)
        warning('off', 'MATLAB:RMDIR:RemovedFromPath')
        rmdir(['system\output\' system.input.control.info.outputName '\*'], 's')
        warning('on', 'MATLAB:RMDIR:RemovedFromPath')
    end
    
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
    
    % Write initial conditions
    writeOutput(system)
end

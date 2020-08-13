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
        outputDir = dir(['system\output\' system.input.control.info.outputName]);
        for iD = 3:numel(outputDir)
            if (outputDir(iD).isdir)
                rmdir(['system\output\' system.input.control.info.outputName '\' outputDir(iD).name],'s')
            else
                delete(['system\output\' system.input.control.info.outputName '\' outputDir(iD).name])
            end
        end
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
    
    % Overwrite initial fields with variables from previous simulation (optional)
    if (system.input.control.info.functions.readFields)
        displayMessage(system, 'Running readFields')
        system = assignReadFields(system);
        displayMessage(system, 'Finished running readFields')
    end
    
    % Generate system of equation
    system = generateSolver(system);
    
    % Write initial conditions
    writeOutput(system)
end

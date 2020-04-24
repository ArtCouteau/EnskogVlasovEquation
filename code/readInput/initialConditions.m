function system = initialConditions(system)
    % Assign initial values to variables
    
    % Selection of variables and equations to solve
    switch system.input.control.info.solver
        case '1stOrder'
            system.solver.info.equations = ...
                {'density','momentum'};
%                 {'density','momentum','energy','stressTensor','heatFlux'};
            system.solver.info.variables = ...
                {'density','velocity'};
%                 {'density','velocity','energy','stressTensor','heatFlux'};
            system.solver.info.nVariables = numel(system.solver.info.variables);
        
        otherwise
            warning('Unknown type of solver. Check control file')
            system.error.message = 'Unknown type of solver';
            return
    end
    
    % Initiate time
    system.solver.info.time = 0;
    
    % Generate variables structures
    system = generateVariables(system);
    
    % Generate grid information and matrices for solution variables
    system = generateGrid(system);
    
    % Assign initial values to variables and construct boundary conditions
    system = assignInitialFieldsAndBC(system);
    
    % Overwrite initial fields with info specified in setFields (optional)
    system = readSetFields(system);
end

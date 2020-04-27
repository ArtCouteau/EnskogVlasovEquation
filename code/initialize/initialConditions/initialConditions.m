function system = initialConditions(system)
    % Assign initial values to variables
    
    controlInfo = system.input.control.info;
    
    % Selection of variables and equations to solve
    switch controlInfo.solver
        case '1stOrder'
            system.solver.info.equations = ...
                {'density','momentum','energy','stressTensor','heatFlux'};
            system.solver.info.variables = ...
                {'density','velocity','energy','stressTensor','heatFlux'};
            system.solver.info.nVariables = numel(system.solver.info.variables);
        
        otherwise
            warning('Unknown type of solver. Check control file')
            system.error.message = 'Unknown type of solver';
            return
    end
    
    % Initiate time
    system.solver.info.time = 0;
    
    % Generate variables and solution variable (later used in solver) structures
    system = generateVariables(system);
    
    % Generate grid information and matrices for solution variables
    system = generateGrid(system);
    
    % Assign initial values to variables and construct boundary conditions
    system = assignInitialFieldsAndBC(system);
end

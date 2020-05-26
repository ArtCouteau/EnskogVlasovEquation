function system = initialConditions(system)
    % Assign initial values to variables
    
    controlInfo = system.input.control.info;
    
    % Selection of variables and equations to solve
    switch controlInfo.solver.name
        case 'test'
            system.solver.info.equations = ...
                {'mass'};
            system.solver.info.variables = ...
                {'density'};
            
        case '0thOrder'
            system.solver.info.equations = ...
                {'mass','momentum','energy'};
            system.solver.info.variables = ...
                {'density','velocity','energy'};
            
        case '1stOrder'
            system.solver.info.equations = ...
                {'mass','momentum','energy','stressTensor','heatFlux'};
            system.solver.info.variables = ...
                {'density','velocity','energy','stressTensor','heatFlux'};
        
        otherwise
            system.error.message = 'Unknown type of solver';
            error('Unknown type of solver. Check control file')
    end
    
    system.solver.info.nVariables = numel(system.solver.info.variables);
    
    % Initiate time
    system.solver.time = 0;
    
    % Generate variable structures
    system = generateVariables(system);
    
    % Generate grid information and matrices for solution variables
    system = generateGrid(system);
    
    % Assign initial values to variables and construct boundary conditions
    system = assignInitialFieldsAndBC(system);
end

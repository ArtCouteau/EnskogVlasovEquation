function system = initialConditions(system)
    % Assign initial values to variables
    
    controlInfo = system.input.control.info;
    
    % Selection of variables and equations to solve
    switch controlInfo.solver.order
        case {'1stOrder','1stOrder1D'}
            % TEST FOR EQUATION TRANSLATOR
%             system.solver.info.equations = ...
%                 {'density','momentum','energy','stressTensor','heatFlux'};
%             system.solver.info.variables = ...
%                 {'density','velocity','energy','stressTensor','heatFlux'};
            system.solver.info.equations = ...
                {'density'};
            system.solver.info.variables = ...
                {'density'};
            system.solver.info.nVariables = numel(system.solver.info.variables);
        
        otherwise
            system.error.message = 'Unknown type of solver';
            error('Unknown type of solver. Check control file')
    end
    
    % Initiate time
    system.solver.time = 0;
    
    % Generate variable structures
    system = generateVariables(system);
    
    % Generate grid information and matrices for solution variables
    system = generateGrid(system);
    
    % Assign initial values to variables and construct boundary conditions
    system = assignInitialFieldsAndBC(system);
end

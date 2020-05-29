function system = initialConditions(system)
    % Assign initial values to variables
    
    controlInfo = system.input.control.info;
    
    % Selection of variables and equations to solve
    switch controlInfo.solver.name
        case 'test'
            system.solver.info.equations = ...
                {'testEquation'};
            system.solver.info.variables = ...
                {'density'};
            
        case '0thOrder'
            system.solver.info.equations = ...
                {'massConservation',...
                 'momentumConservation',...
                 'energyConservation'};
            system.solver.info.variables = ...
                {'density','velocity','energy'};
            
        case '1stOrder'
            system.solver.info.equations = ...
                {'massConservation',...
                 'momentumConservation',...
                 'energyConservation',...
                 'stressTensorConstitutive',...
                 'heatFluxConstitutive'};
            system.solver.info.variables = ...
                {'density','velocity','energy','stressTensor','heatFlux'};
        
        otherwise
            system.error.message = 'Unknown type of solver';
            error('Unknown type of solver. Check control file')
    end
    
    system.solver.info.nVariables = numel(system.solver.info.variables);
    
    % Initiate time
    timeControl.time = 0;
    timeControl.iter = 0;
    timeControl.nIter = floor(controlInfo.tEnd/controlInfo.deltaT);
    system.solver.timeControl = timeControl;    
    
    % Generate variable structures
    system = generateVariables(system);
    
    % Generate grid information and matrices for solution variables
    system = generateGrid(system);
    
    % Assign initial values to variables and construct boundary conditions
    system = assignInitialFieldsAndBC(system);
end

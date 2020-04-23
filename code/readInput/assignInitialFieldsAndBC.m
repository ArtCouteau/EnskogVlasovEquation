function system = assignInitialFieldsAndBC(system)
    % Assign initial fields to variables and construct associated boundary
    % conditions
        
    solverInfo = system.solver.info;

    % Read initial fields and BC XML Files
    system = readInitialFieldsAndBC(system);
    
    boundaryNames = {'bottom','top','left','right','front','back'};
    for i = 1:solverInfo.nVariables
        % Read default value for initial field and assign it to the whole domain
        
    
        % Assign boundary conditions and convert strings to double (if necessary)
        tBoundaries = system.solver.variables.(solverInfo.variables{i}).boundaries;
        for j = 1:numel(boundaryNames)
            % If no boundary condition type has been specified, set it to periodic
            if (~(isfield(tBoundaries, (boundaryNames{j}))))
                tBoundaries.(boundaryNames{j}).type = 'periodic';
            end
            
            switch tBoundaries.(boundaryNames{j}).type
                case 'noJump'
                    tBoundaries.(boundaryNames{j}) =  ...
                        convStructFields2Num(tBoundaries.(boundaryNames{j}),{'value'});
                        
                case 'periodic'
                    
                otherwise
                    warning(['Unknown type of boundary condition for ' ...
                             solverInfo.variables{i} ' at ' boundaryNames{j} ...
                             '. Check 0/' solverInfo.variables{i} ' file'])
                    system.error.message = 'Unknown type of solver';
                    return
            end
        end
        
        % Store boundary information back into system
        system.solver.variables.(solverInfo.variables{i}).boundaries = tBoundaries;
    end
end

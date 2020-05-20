function system = readInitialFieldsAndBC(system)
    % Read and assign initial values to variables
    
    solverInfo = system.solver.info;
    boundaryNames = {'bottom','top','left','right','front','back'};
    
    % Read initial values XML files
    for i = 1:solverInfo.nVariables
        system.solver.variables.(solverInfo.variables{i}) = ...
                readXMLFile(system.solver.variables.(solverInfo.variables{i}), ...
                    ['system\0\' solverInfo.variables{i} '.xml']);
                            
        % Converts strings to double
        system.solver.variables.(solverInfo.variables{i}) = ...
            convStructFields2Num(system.solver.variables.(solverInfo.variables{i}), {'defaultValue'});
        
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

function system = readInitialFieldsAndBC(system)
    % Read and assign initial values to variables
    
    solverInfo = system.solver.info;
    boundaryNames = {'bottom','top','left','right','front','back'};
    
    % Read initial values XML files
    for iNV = 1:solverInfo.nVariables
        system.solver.variables.(solverInfo.variables{iNV}) = ...
                readXMLFile(system.solver.variables.(solverInfo.variables{iNV}), ...
                    ['system\0\' solverInfo.variables{iNV} '.xml']);
                            
        % Converts strings to double
        system.solver.variables.(solverInfo.variables{iNV}) = ...
            convStructFields2Num(system.solver.variables.(solverInfo.variables{iNV}), {'defaultValue'});
        
        % Assign boundary conditions and convert strings to double (if necessary)
        tBoundaries = system.solver.variables.(solverInfo.variables{iNV}).boundaries;
        for jBN = 1:numel(boundaryNames)
            % If no boundary condition type has been specified, set it to periodic
            if (~(isfield(tBoundaries, (boundaryNames{jBN}))))
                tBoundaries.(boundaryNames{jBN}).type = 'periodic';
            end
            
            switch tBoundaries.(boundaryNames{jBN}).type
                case {'fixedValue'}
                    tBoundaries.(boundaryNames{jBN}) =  ...
                        convStructFields2Num(tBoundaries.(boundaryNames{jBN}),{'value'});
                        
                case {'periodic', 'noBC', 'zeroGradient'}
                    
                otherwise
                    error(['Unknown type of boundary condition for ' ...
                             solverInfo.variables{iNV} ' at ' boundaryNames{jBN} ...
                             '. Check 0/' solverInfo.variables{iNV} ' file'])
            end
        end
        
        % Store boundary information back into system
        system.solver.variables.(solverInfo.variables{iNV}).boundaries = tBoundaries;
    end
end

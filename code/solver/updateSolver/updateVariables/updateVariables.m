function system = updateVariables(system)
    % Update the variables
    
    timeFields = system.input.control.info.schemes.temporal.timeFields;
    geometryInfo = system.input.geometry.info;
    solverInfo = system.solver.info;
    solVariable = system.solver.equations.solutionVariable;
    
    % Updates variables from solution variable -> USELESS ?
    for iTF = 1:numel(timeFields)
        idxSolVar = 1;
        for jSV = 1:numel(solverInfo.variables)
            tVariableJ = system.solver.variables.(solverInfo.variables{jSV});
            switch tVariableJ.type
                case 'scalar'
                    tVariableJ.field.(timeFields{iTF}) = ...
                        solVariable.field.(timeFields{iTF}) ...
                        (idxSolVar:idxSolVar + geometryInfo.nPoints - 1);
                    idxSolVar = idxSolVar + geometryInfo.nPoints;

                case {'vector','symmMatrix'}
                    fieldnamesVT = fieldnames(tVariableJ.field.(timeFields{iTF}));
                    for kVT = 1:numel(fieldnamesVT)
                        tVariableJ.field.(timeFields{iTF}).(fieldnamesVT{kVT}) = ...
                            solVariable.field.(timeFields{iTF}) ...
                            (idxSolVar:idxSolVar + geometryInfo.nPoints - 1);
                        idxSolVar = idxSolVar + geometryInfo.nPoints;
                    end
                    
                otherwise
                    error(['Unknown type of variable ' type]) 
            end
            
            % Store variable updated value back into system
            system.solver.variables.(solverInfo.variables{jSV}) = tVariableJ;
        end
    end
end

function system = generateSolutionVariable(system)
    % Generates the solution variable, containing all variables having a
    % conservation equation
    
    timeFields = system.input.control.info.schemes.temporal.timeFields;
    geometryInfo = system.input.geometry.info;
    solverInfo = system.solver.info;
    
    % Generate solution variable struct
    system.solver.equationSystem.solutionVariable = [];
    solVariable = system.solver.equationSystem.solutionVariable;
    
    solVariable.numelem = 0;
    for iSV = 1:numel(solverInfo.variables)
        switch system.solver.variables.(solverInfo.variables{iSV}).type
            case 'scalar'
                solVariable.numelem = solVariable.numelem + 1;
                
            case {'vector','symmMatrix'}
                solVariable.numelem = solVariable.numelem + ...
                    numel(system.solver.variables.(solverInfo.variables{iSV}).field.n);

            otherwise
                error(['Unknown type of variable ' type]) 
        end
    end
    
    % Set the solution variable to zero
    for iTF = 1:numel(timeFields)
        solVariable.field.(timeFields{iTF}) = ...
            zeros(solVariable.numelem*geometryInfo.nPoints,1);
    end
    
    % Assign to the solution variable the initial values of the variables
    for iTF = 1:numel(timeFields)
        idxSolVar = 1;
        for jSV = 1:numel(solverInfo.variables)
            tVariableJ = system.solver.variables.(solverInfo.variables{jSV});
            switch tVariableJ.type
                case 'scalar'
                    solVariable.field.(timeFields{iTF})(idxSolVar:idxSolVar + geometryInfo.nPoints - 1) = ...
                            tVariableJ.field.(timeFields{iTF});
                    solVariable.idxVariable.(solverInfo.variables{jSV}) = idxSolVar;
                    idxSolVar = idxSolVar + geometryInfo.nPoints;

                case {'vector','symmMatrix'}
                    fieldnamesVT = fieldnames(tVariableJ.field.(timeFields{iTF}));
                    for kVT = 1:numel(fieldnamesVT)
                        solVariable.field.(timeFields{iTF})(idxSolVar:idxSolVar + geometryInfo.nPoints - 1) = ...
                                tVariableJ.field.(timeFields{iTF}).(fieldnamesVT{kVT});
                        solVariable.idxVariable.(solverInfo.variables{jSV}).(fieldnamesVT{kVT}) = idxSolVar;
                        idxSolVar = idxSolVar + geometryInfo.nPoints;
                    end
                    
                otherwise
                    error(['Unknown type of variable ' type]) 
            end
        end
    end
    
    % Store solution variable info back into system
    system.solver.equationSystem.solutionVariable = solVariable;
end

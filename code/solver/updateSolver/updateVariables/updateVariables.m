function system = updateVariables(system)
    % Update the variables
    
    geometryInfo = system.input.geometry.info;
    solverInfo = system.solver.info;
    solVariable = system.solver.equationSystem.solutionVariable;
    
    % Updates variables from solution variable
    idxSolVar = 1;
    for iSV = 1:numel(solverInfo.variables)
        tVariableI = system.solver.variables.(solverInfo.variables{iSV});
        switch tVariableI.type
            case 'scalar'
%                 tVariableI.field.('nM1') = tVariableI.field.('n');
                tVariableI.field.('n') = ...
                    solVariable.field(idxSolVar:idxSolVar + geometryInfo.nPoints - 1);
                idxSolVar = idxSolVar + geometryInfo.nPoints;

            case {'vector','symmMatrix'}
                fieldnamesVT = fieldnames(tVariableI.field.n);
                for jVT = 1:numel(fieldnamesVT)
%                     tVariableI.field.('nM1').(fieldnamesVT{jVT}) = ...
%                         tVariableI.field.('n').(fieldnamesVT{jVT});
                    tVariableI.field.('n').(fieldnamesVT{jVT}) = ...
                        solVariable.field(idxSolVar:idxSolVar + geometryInfo.nPoints - 1);
                    idxSolVar = idxSolVar + geometryInfo.nPoints;
                end

            otherwise
                error(['Unknown type of variable ' type]) 
        end

        % Store variable updated value back into system
        system.solver.variables.(solverInfo.variables{iSV}) = tVariableI;
    end
end

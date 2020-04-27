function system = assignInitialFieldsAndBC(system)
    % Assign initial fields to variables and construct associated boundary
    % conditions
        
    solverInfo = system.solver.info;

    % Read initial fields and BC XML files
    system = readInitialFieldsAndBC(system);
    
    for iNV = 1:solverInfo.nVariables
        tVariableI = system.solver.variables.(solverInfo.variables{iNV});
        
        % Assign initial value to the whole domain
        tFieldNamesT = fieldnames(tVariableI.field);
        for jFNT = 1:numel(tFieldNamesT)
            tVariableI.field.(tFieldNamesT{jFNT}) = ...
                assignVariablesInitialFields(tVariableI.type, ...
                    tVariableI.field.(tFieldNamesT{jFNT}), tVariableI.defaultValue);
        end
    
        % Store variables initial values information back into system
        system.solver.variables.(solverInfo.variables{iNV}) = tVariableI;
    end
end

% ----- Local function assignVariablesInitialFields -----
function struct = assignVariablesInitialFields(type, struct, defaultValue)
    % Generate variable fields according to the type of the variable
    
    switch type
        case 'scalar'
            struct = defaultValue*ones(size(struct));

        case {'vector','symmMatrix'}
            fieldnamesS = fieldnames(struct);
            for iFN = 1:numel(fieldnamesS)
                struct.(fieldnamesS{iFN}) = defaultValue.(fieldnamesS{iFN})* ...
                    ones(size(struct.(fieldnamesS{iFN})));
            end

        otherwise
            error(['Unknown type of variable ' type]) 
    end
end

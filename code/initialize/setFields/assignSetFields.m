function system = assignSetFields(system)
    % Overwrite initial fields values
        
    % Read setFields XML file
    system = readSetFields(system);
    
    setFields = system.functions.setFields;
    
    fieldNamesSF = fieldnames(setFields);
    for iFN = 1:numel(fieldNamesSF)
        if (ismember(fieldNamesSF{iFN}, system.solver.info.variables))
            tVariableI = system.solver.variables.(fieldNamesSF{iFN});

            fieldnamesV = fieldnames(setFields.(fieldNamesSF{iFN}));
            for jFN = 1:numel(fieldnamesV)
                fieldnamesT = fieldnames(tVariableI.field);
                for kNT = 1:numel(fieldnamesT)
                    tVariableI.field.(fieldnamesT{kNT}) = ...
                        assignVariablesSetFields(tVariableI.type, ...
                            tVariableI.field.(fieldnamesT{kNT}), ...
                            setFields.(fieldNamesSF{iFN}).(fieldnamesV{jFN}));
                end
            end
        
            % Store variables setFields values back into system
            system.solver.variables.(fieldNamesSF{iFN}) = tVariableI;
        end
    end
end

% ----- Local function assignVariablesSetFields -----
function struct = assignVariablesSetFields(type, struct, setFieldsStruct)
    % Assign variable fields according to the type of the variable

    nodes = setFieldsStruct.type.domain.nodes;
    switch type
        case 'scalar'
            struct(nodes.X0:nodes.X1,nodes.Y0:nodes.Y1,nodes.Z0:nodes.Z1) = ...
                setFieldsStruct.value;

        case {'vector','symmMatrix'}
            fieldnamesS = fieldnames(struct);
            for iFN = 1:numel(fieldnamesS)
                struct.(fieldnamesS{iFN})(nodes.X0:nodes.X1,nodes.Y0:nodes.Y1,nodes.Z0:nodes.Z1) = ...
                    setFieldsStruct.value.(fieldnamesS{iFN});
            end

        otherwise
            error(['Unknown type of variable ' type])
    end
end

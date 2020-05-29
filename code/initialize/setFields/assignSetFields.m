function system = assignSetFields(system)
    % Overwrite initial fields values
    
    nPoints = system.input.geometry.info.nPoints;
        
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
                        assignVariablesSetFields(...
                            setFields.(fieldNamesSF{iFN}).(fieldnamesV{jFN}).type.name, ...
                            tVariableI.type, ...
                            tVariableI.field.(fieldnamesT{kNT}), ...
                            setFields.(fieldNamesSF{iFN}).(fieldnamesV{jFN}));                            
                end
            end
        
            % Store variables setFields values back into system
            system.solver.variables.(fieldNamesSF{iFN}) = tVariableI;
        end
    end
    
    function struct = assignVariablesSetFields(typeSF, typeVar, struct, setFieldsStruct)
        % Assign variable fields according to the type of the variable

        switch typeSF
            case 'box'
                nodes = setFieldsStruct.type.domain.nodes;  
                switch typeVar
                    case 'scalar'
                        struct(nodes.X0:nodes.X1,nodes.Y0:nodes.Y1,nodes.Z0:nodes.Z1) = ...
                            setFieldsStruct.type.value;

                    case {'vector','symmMatrix'}
                        fieldnamesS = fieldnames(struct);
                        for iFNS = 1:numel(fieldnamesS)
                            struct.(fieldnamesS{iFNS})(nodes.X0:nodes.X1,nodes.Y0:nodes.Y1,nodes.Z0:nodes.Z1) = ...
                                setFieldsStruct.value.(fieldnamesS{iFNS});
                        end

                    otherwise
                        error(['Unknown type of variable ' typeVar])
                end

            case 'expression'
                display1DWarnings(system, 'problem to apply conditions')
                
                condition = setFieldsStruct.type.condition;
                expression = setFieldsStruct.type.expression;
                mesh = system.solver.mesh;
                
                % Replace unrecognized characters in condition
                condition = transformCondition(condition);

                % Assign parameters value if used in expression
                fieldNamesP = fieldnames(system.input.constants.parameters);
                for iP = 1:numel(fieldNamesP)
                    if (~(isempty(strfind(expression, fieldNamesP{iP}))))
                        expression = ...
                            strrep(expression, fieldNamesP{iP}, ['parameter.' fieldNamesP{iP}]);
                        parameter.(fieldNamesP{iP}) = ...
                            system.input.constants.parameters.(fieldNamesP{iP});
                    end
                end
                
                switch typeVar
                    case 'scalar'
                        condition = strrep(condition, 'mesh.x', 'mesh.x(iP)');
                        expression = strrep(expression, 'mesh.x', 'mesh.x(iP)');
                        for iP = 1:nPoints
                            if (eval(condition))
                                struct(iP,1,1) = eval(expression);
                            end
                        end

                    case {'vector','symmMatrix'}
                        error('not implemented')

                    otherwise
                        error(['Unknown type of variable ' typeVar])
                end
        end
    end
end



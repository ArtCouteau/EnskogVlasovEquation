function system = readSetFields(system)
    % Reads user info for initial fields
    
    % Reads XML initialFields file
    setFields = [];
    setFields = readXMLFile(setFields, [system.mainPath '\system\setFields.xml']);
    
    % Converts strings to other types (if necessary)
    fieldNamesSF = fieldnames(setFields);
    for i = 1:numel(fieldNamesSF)
        fieldNamesSFChild = fieldnames(setFields.(fieldNamesSF{i}));
        for j = 1:numel(fieldNamesSFChild)
            switch setFields.(fieldNamesSF{i}).(fieldNamesSFChild{j}).type.name
                case 'box'
                    setFields.(fieldNamesSF{i}).(fieldNamesSFChild{j}) = ...
                        convStructFields2Num(setFields.(fieldNamesSF{i}).(fieldNamesSFChild{j}), ...
                                             {'value'});
                    setFields.(fieldNamesSF{i}).(fieldNamesSFChild{j}).type = ...
                        convStructFields2Num(setFields.(fieldNamesSF{i}).(fieldNamesSFChild{j}).type, ...
                                             {'domain'});
                    setFields.(fieldNamesSF{i}).(fieldNamesSFChild{j}) = ...
                        convDomain2Coordinates(setFields.(fieldNamesSF{i}).(fieldNamesSFChild{j}), ...
                            system.solver.mesh);

                otherwise
                    system.error.message = ['Unknown type of setField constructor' ...
                        setFields.(fieldNamesSF{i}).(fieldNamesSFChild{j}).type.name];
                    error('Unknown type of setField constructor. Check setFields file')
            end
        end
    end
    
    % Stores control information in system structure
    system.functions.setFields = setFields;
end

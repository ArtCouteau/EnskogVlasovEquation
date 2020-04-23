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
                                             {'x0','x1','y0','y1','z0','z1'});

                otherwise
                    warning('Unknown type of initial field constructor. Check initialFields file')
                    system.error.message = 'Unknown type of initial field constructor';
                    return    
            end
        end
    end
    
    % Stores control information in system structure
    system.setFields = setFields; % Debug
end

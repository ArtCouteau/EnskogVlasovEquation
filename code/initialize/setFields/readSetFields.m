function system = readSetFields(system)
    % Reads user info for initial fields
    
    % Reads XML initialFields file
    setFields = [];
    setFields = readXMLFile(setFields, [system.mainPath '\system\functions\setFields.xml']);
    
    % Converts strings to other types (if necessary)
    fieldNamesSF = fieldnames(setFields);
    for iSF = 1:numel(fieldNamesSF)
        fieldNamesSFChild = fieldnames(setFields.(fieldNamesSF{iSF}));
        for jSFC = 1:numel(fieldNamesSFChild)
            switch setFields.(fieldNamesSF{iSF}).(fieldNamesSFChild{jSFC}).type.name
                case 'box'
                    setFields.(fieldNamesSF{iSF}).(fieldNamesSFChild{jSFC}).type = ...
                        convStructFields2Num(setFields.(fieldNamesSF{iSF}).(fieldNamesSFChild{jSFC}).type, ...
                                             {'value','domain'});
                    setFields.(fieldNamesSF{iSF}).(fieldNamesSFChild{jSFC}) = ...
                        convDomain2Coordinates(setFields.(fieldNamesSF{iSF}).(fieldNamesSFChild{jSFC}), ...
                            system.solver.mesh);
                        
                case 'expression'

                otherwise
                    system.error.message = ['Unknown type of setField constructor' ...
                        setFields.(fieldNamesSF{iSF}).(fieldNamesSFChild{jSFC}).type.name];
                    error('Unknown type of setField constructor. Check setFields file')
            end
        end
    end
    
    % Stores control information in system structure
    system.functions.setFields = setFields;
end

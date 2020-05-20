function system = readConstants(system)
    % Reads user info for control
    
    % Reads XML control file
    constants = [];
    constants = readXMLFile(constants, [system.mainPath '\system\constant\constants.xml']);
    
    % Converts strings to other types (if necessary)
    constants = convStructFields2Num(constants, {'parameters'});
    
    % Stores control information in system structure
    system.input.constants = constants;
end
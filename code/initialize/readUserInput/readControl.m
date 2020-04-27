function system = readControl(system)
    % Reads user info for control
    %     - solver: type of solver
    %     - deltaT: time step
    %     - tEnd: duration of the simulation
    %     - outputFile: name of output files
    
    % Reads XML control file
    control = [];
    control = readXMLFile(control, [system.mainPath '\system\control.xml']);
    
    % Converts strings to other types (if necessary)
    control.info = convStructFields2Num(control.info, {'deltaT','tEnd','display','functions'});
    
    % Stores control information in system structure
    system.input.control = control;
end

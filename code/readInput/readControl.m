function system = readControl(system)
    % Reads user info for control
    %     - solver: type of solver
    %     - deltaT: time step
    %     - tEnd: duration of the simulation
    %     - outputFile: name of output files
    
    % Read XML control file
    control = readXMLFile([system.mainPath '\system\control.xml']);
    
    % Convert strings to other types (if necessary)
    control.deltaT.value = str2double(control.deltaT.value);
    control.tEnd.value = str2double(control.tEnd.value);
    
    % Store control information in system structure
    system.input.control = control;
end

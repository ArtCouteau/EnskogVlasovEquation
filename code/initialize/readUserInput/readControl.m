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
            
    % Check number of time steps needed to construct solution, based on
    % temporal scheme
    switch control.info.schemes.temporal
        case {'EulerForward','EulerBackward'}
            control.info.schemes.timeFields = {'n','nM1'};

        otherwise
            system.error.message = 'Unknown type of time scheme';
            error(['Unknown type of time scheme ' sovlerInfo.timeScheme ...
                     '. Check system/control file'])
    end
    
    % Stores control information in system structure
    system.input.control = control;
end

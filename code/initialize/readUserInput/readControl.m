function system = readControl(system)
    % Reads user info for control
    
    % Reads XML control file
    control = [];
    control = readXMLFile(control, [system.mainPath '\system\control.xml']);
    
    % Converts strings to other types (if necessary)
    control.info = convStructFields2Num(control.info, ...
        {'deltaT','tEnd','tOutput','display','functions'});
            
    % Check number of time steps needed to construct solution, based on
    % temporal scheme
    switch control.info.schemes.temporal.scheme
        case 'EulerForward'
            control.info.schemes.temporal.timeFields = {'n','nM1'};
            control.info.schemes.temporal.theta = 0;
            
        case 'EulerBackward'
            control.info.schemes.temporal.timeFields = {'n','nM1'};
            control.info.schemes.temporal.theta = 1;
            
        case 'Crank-Nicholson'
            control.info.schemes.temporal.timeFields = {'n','nM1'};
            control.info.schemes.temporal.theta = 0.5;

        otherwise
            system.error.message = 'Unknown type of time scheme';
            error(['Unknown type of time scheme ' solverInfo.timeScheme ...
                     '. Check system/control file'])
    end
    
    % Check if the simulation is 1D, otherwise not implemented
    if (~(strcmp(control.info.solver.dimensions, '1D')))
        error('Simulations other than 1D is not implemented')
    end
    
    % Stores control information in system structure
    system.input.control = control;
end

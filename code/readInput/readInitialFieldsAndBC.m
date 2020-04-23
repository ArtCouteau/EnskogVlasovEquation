function system = readInitialFieldsAndBC(system)
    % Read and assign initial values to variables
    
    solverInfo = system.solver.info;
    
    % Read initial values XML files
    for i = 1:solverInfo.nVariables
        system.solver.variables.(solverInfo.variables{i}) = ...
                readXMLFile(system.solver.variables.(solverInfo.variables{i}), ...
                    ['system\0\' solverInfo.variables{i} '.xml']);
    end
end

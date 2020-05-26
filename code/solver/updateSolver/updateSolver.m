function system = updateSolver(system)
    % Update solver: variables, time
    
    % Update variables from solution variable
    system = updateVariables(system);

    % Update time
    switch system.input.control.info.solver.timeEvolution
        case 'steadyState'
            system.solver.time = system.input.control.info.tEnd;
        case 'transient'
            system.solver.time = system.solver.time + system.input.control.info.deltaT;
        otherwise
            error(['Unknown timeEvolution type ' ...
                system.input.control.info.solver.timeEvolution ...
                '. Check control file'])
    end
end

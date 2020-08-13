function system = updateSolver(system)
    % Update solver: variables, time
    
    timeControl = system.solver.timeControl;
    
    % Update variables from solution variable
    system = updateVariables(system);

    % Update time
    switch system.input.control.info.solver.timeEvolution
        case 'steadyState'
            timeControl.iter = timeControl.nIter;
            timeControl.time = 1;
        case 'transient'
            timeControl.iter = timeControl.iter + 1;
            timeControl.time = timeControl.time + system.input.control.info.deltaT;
        otherwise
            error(['Unknown timeEvolution type ' ...
                   system.input.control.info.solver.timeEvolution ...
                   '. Check control file'])
    end
    
    % Store time control info back into solver
    system.solver.timeControl = timeControl;
end

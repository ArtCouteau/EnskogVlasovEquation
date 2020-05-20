function system = updateSolver(system)
    % Update solver: variables, time step, system of equation
    
    controlInfo = system.input.control.info;
    
    % Update variables from solution variable
    system = updateVariables(system);
    
    % Update system of equation (if necessary)
%     system = updateEquationSystem(system);

    % Update time
    system.solver.time = system.solver.time + controlInfo.deltaT;
end

function system = solve(system)
    % Main solver function
    %
    % Run the simulation until specified time
    
    controlInfo = system.input.control.info;
    
    % Time loop
    while(system.solver.time < controlInfo.tEnd)
        % Solve equations
        system = solveEquationSystem(system);
        
        % Update variables and time step
        system = updateSolver(system);
        
        % Write output files
        writeOutput(system);
        
        % Display progress
        displayProgression(system)
    end
end

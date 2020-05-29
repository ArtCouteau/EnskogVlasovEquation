function system = solve(system)
    % Main solver function
    %
    % Run the simulation until specified time
    
    % Time loop
    while(system.solver.timeControl.iter < system.solver.timeControl.nIter)        
        % Solve system of equations
        system = solveEquationSystem(system);
        
        % Update variables and time
        system = updateSolver(system);
        
        % Write output files
        writeOutput(system);
        
        % Display progress
        displayProgression(system)
    end
end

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
%         writeOutput(system);

        disp(['Courant number: max = ' ...
            num2str(max(abs(system.solver.variables.velocity.field.n.X* ...
            system.input.control.info.deltaT/system.solver.mesh.deltaX))) ...
            ', mean = ' ...
            num2str(mean(abs(system.solver.variables.velocity.field.n.X* ...
            system.input.control.info.deltaT/system.solver.mesh.deltaX)))])
        
        figure(1)
        plot(system.solver.variables.density.field.n)
        figure(2)
        plot(system.solver.variables.velocity.field.n.X)
        figure(3)
        plot(system.solver.variables.energy.field.n)
        drawnow
        
        % Display progress
        displayProgression(system)
    end
end

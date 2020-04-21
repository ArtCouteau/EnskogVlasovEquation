function system = solveFirstOrder(system)
    % Solve the 1st order system: Navier-Stokes-Fourier
    
    control = system.input.control;
    solver = system.solver;
    
    % Initiate time
    solver.info.time.value = 0;
    
    % Time loop
    while(solver.info.time.value < control.tEnd.value)
        % Solve equations
        system = solveMassConservation(system);
        system = solveMomentumConservation(system);
        system = solveEnergyConservation(system);
        system = solveStressTensor(system);
        system = solveHeatFlux(system);
        
        % Update variables and time step
        solver.info.time.value = solver.info.time.value + control.detltaT.value;
        
        % Display progress
        if (mod(solver.info.time.value/control.tEnd.value, 0.1) == 0)
            disp ...
            ( ...
                ['Simulation progress: ' ...
                num2str(solver.info.time.value/control.tEnd.value) ...
                ' %'] ...
            )
        end
    end
end

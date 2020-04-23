function system = solveFirstOrder(system)
    % Solve the 1st order system: Navier-Stokes-Fourier
      
    control = system.input.control;
    
    % Time loop
    while(system.solver.info.time < control.tEnd)
        % Solve equations
        system = solveFirstOrderMassConservation(system);
        system = solveFirstOrderMomentumConservation(system);
        system = solveFirstOrderEnergyConservation(system);
        system = solveFirstOrderStressTensor(system);
        system = solveFirstOrderHeatFlux(system);
        
        % Update variables and time step
        system.solver.info.time = system.solver.info.time + control.deltaT;
        
        % Display progress
        % !!/\!!
        if (mod(system.solver.info.time/control.tEnd, 0.1) <= control.deltaT*0.1) % Works but nor great
        % !!/\!!    
            disp ...
            ( ...
                ['Simulation progress: ' ...
                num2str(100*system.solver.info.time/control.tEnd) ...
                ' %'] ...
            )
        end
    end
end

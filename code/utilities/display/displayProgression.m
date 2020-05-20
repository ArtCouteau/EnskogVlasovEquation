function displayProgression(system)
    % Displays progression if user has selected displayProgression
    
    if (system.input.control.info.display.displayProgression)
        if (mod(floor(100*system.solver.info.time/control.tEnd), 10) <= control.deltaT*0.1)  
            disp(['Simulation progress: ' ...
                 num2str(floor(100*system.solver.info.time/control.tEnd)) ' %'])
        end
    end
end
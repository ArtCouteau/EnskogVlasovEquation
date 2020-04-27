function displayProgression(system)
    % Displays progression if user has selected displayProgression
    
    if (system.input.control.info.display.displayProgression)
        % !!/\!!
        if (mod(system.solver.info.time/control.tEnd, 0.1) <= control.deltaT*0.1) % Works but nor great
        % !!/\!!    
            disp(['Simulation progress: ' ...
                 num2str(100*system.solver.info.time/control.tEnd) ' %'])
        end
    end
end
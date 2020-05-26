function displayProgression(system)
    % Displays progression if user has selected displayProgression
    
    controlInfo = system.input.control.info;
    
    if (controlInfo.display.displayProgression)
        if (mod(100*system.solver.time/controlInfo.tEnd, 10) == 0)
            disp(['Simulation progress: ' ...
                 num2str(floor(100*system.solver.time/controlInfo.tEnd)) ' %'])
        end
    end
end
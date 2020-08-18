function displayProgression(system)
    % Displays progression if user has selected displayProgression
    
    controlInfo = system.input.control.info;
    geometryInfo = system.input.geometry.info;
    timeControl = system.solver.timeControl;
    
    % Courant number
    if (isfield(system.solver.variables, 'velocity'))
        disp(['Courant number: Co_max = ' ...
              num2str(max(abs(system.solver.variables.velocity.field.n.X* ...
              system.input.control.info.deltaT/system.solver.mesh.deltaX))) ...
              ', Co_mean = ' ...
              num2str(mean(abs(system.solver.variables.velocity.field.n.X* ...
              system.input.control.info.deltaT/system.solver.mesh.deltaX)))])
    elseif (isfield(system.input.constants.parameters, 'velocity'))
        disp(['Courant number: Co = ' ...
              num2str(system.input.constants.parameters.velocity* ...
              system.input.control.info.deltaT/system.solver.mesh.deltaX)])
    end
        
    % Plot variables
%     figure(1)
%     set(gcf, 'Units', 'Normalized', 'OuterPosition', [0, 0.25, 1, 0.75]);
%     fieldNamesV = fieldnames(system.solver.variables);
%     for iV = 1:numel(fieldNamesV)
%         subplot(1,system.solver.info.nVariables,iV)
%         switch system.solver.variables.(fieldNamesV{iV}).type
%             case 'scalar'
%                 plot(linspace(0,geometryInfo.LX,geometryInfo.nPoints), ...
%                      system.solver.variables.(fieldNamesV{iV}).field.n)
%             case 'vector'
%                 plot(linspace(0,geometryInfo.LX,geometryInfo.nPoints), ...
%                      system.solver.variables.(fieldNamesV{iV}).field.n.X)
%             case 'symmMatrix'
%                 plot(linspace(0,geometryInfo.LX,geometryInfo.nPoints), ...
%                      system.solver.variables.(fieldNamesV{iV}).field.n.XX)
%         end
%         title(system.solver.variables.(fieldNamesV{iV}).name)
%     end
%     drawnow
    
    % Display simulation progression
    if (controlInfo.display.displayProgression)
        if (mod(100*timeControl.iter/timeControl.nIter, 10) == 0)
            disp(['Simulation progress: ' ...
                 num2str(100*timeControl.iter/timeControl.nIter) ' %'])
        end
    end
end
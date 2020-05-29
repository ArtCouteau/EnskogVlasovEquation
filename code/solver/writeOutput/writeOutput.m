function writeOutput(system)
    % Write output at frequency specified in control file
    
    timeControl = system.solver.timeControl;
    
    folderID = ['system\output\' system.input.control.info.outputName];
    
    if (mod(timeControl.iter, system.input.control.info.outputFreq) == 0)
        % Create a folder for the current time step
        mkdir([folderID '\' num2str(timeControl.time)])
        addpath([folderID '\' num2str(timeControl.time)])
        
        % Write an output file for each variable
        fieldNamesV = fieldnames(system.solver.variables);
        for iV = 1:numel(fieldNamesV)
            fileID = fopen([folderID '\' num2str(timeControl.time) '\' fieldNamesV{iV} '.txt'], 'w');
            
            switch system.solver.variables.(fieldNamesV{iV}).type
                case 'scalar'
                    fprintf(fileID, '%6.4f\n', system.solver.variables.(fieldNamesV{iV}).field.n);
                case 'vector'
                    fprintf(fileID, '%6.4f\n', system.solver.variables.(fieldNamesV{iV}).field.n.X);
                case 'symmMatrix'
                    fprintf(fileID, '%6.4f\n', system.solver.variables.(fieldNamesV{iV}).field.n.XX);
            end
            
            fclose(fileID);
        end
    end
    
    
end

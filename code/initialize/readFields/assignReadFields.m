function system = assignReadFields(system)
    % Overwite initial fields value with solution from another simulation
    
    readFieldsDir = dir('system\functions\readFields');
    
    if (numel(readFieldsDir) > 2)
        for iV = 3:numel(readFieldsDir)
            varName = erase(readFieldsDir(iV).name, '.txt');
            fileID = fopen(['system\functions\readFields\' readFieldsDir(iV).name], 'r');
            
            switch system.solver.variables.(varName).type
                case 'scalar'
                    system.solver.variables.(varName).field.n = fscanf(fileID, '%f');
                case 'vector'
                    system.solver.variables.(varName).field.n.X = fscanf(fileID, '%f');
                case 'symmMatrix'
                    system.solver.variables.(varName).field.n.XX = fscanf(fileID, '%f');
            end
            
            fclose(fileID);
        end
    end
end

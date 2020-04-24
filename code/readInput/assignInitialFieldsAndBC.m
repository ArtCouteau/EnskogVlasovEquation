function system = assignInitialFieldsAndBC(system)
    % Assign initial fields to variables and construct associated boundary
    % conditions
        
    solverInfo = system.solver.info;

    % Read initial fields and BC XML Files
    system = readInitialFieldsAndBC(system);
    
    boundaryNames = {'bottom','top','left','right','front','back'};
    for i = 1:solverInfo.nVariables
        tVariableI = system.solver.variables.(solverInfo.variables{i});
        
        % Converts strings to double
        tVariableI.defaultValue = convStructChildrenFields2Num(tVariableI.defaultValue);
        
        % Read default value for initial field and assign it to the whole domain
        tFieldNames = fieldnames(tVariableI.field);
        for j = 1:numel(tFieldNames)
            tVariableI.field.(tFieldNames{j}) = ...
                assignVariablesInitialFields(tVariableI.field.(tFieldNames{j}), ...
                    tVariableI.type, tVariableI.defaultValue);
        end
    
        % Store variables initial values information back into system
        system.solver.variables.(solverInfo.variables{i}) = tVariableI;
        
        % Assign boundary conditions and convert strings to double (if necessary)
        tBoundaries = system.solver.variables.(solverInfo.variables{i}).boundaries;
        for j = 1:numel(boundaryNames)
            % If no boundary condition type has been specified, set it to periodic
            if (~(isfield(tBoundaries, (boundaryNames{j}))))
                tBoundaries.(boundaryNames{j}).type = 'periodic';
            end
            
            switch tBoundaries.(boundaryNames{j}).type
                case 'noJump'
                    tBoundaries.(boundaryNames{j}) =  ...
                        convStructFields2Num(tBoundaries.(boundaryNames{j}),{'value'});
                        
                case 'periodic'
                    
                otherwise
                    warning(['Unknown type of boundary condition for ' ...
                             solverInfo.variables{i} ' at ' boundaryNames{j} ...
                             '. Check 0/' solverInfo.variables{i} ' file'])
                    system.error.message = 'Unknown type of solver';
                    return
            end
        end
        
        % Store boundary information back into system
        system.solver.variables.(solverInfo.variables{i}).boundaries = tBoundaries;
    end
end

% ----- Local function assignVariablesInitialFields -----
function struct = assignVariablesInitialFields(struct, type, defaultValue)
    % Generate variable fields according to the type of the variable
    
    switch type
        case 'scalar'
            struct = defaultValue*ones(size(struct));

        case 'vector'
            struct.X = defaultValue.X*ones(size(struct.X));
            struct.Y = defaultValue.Y*ones(size(struct.Y));
            struct.Z = defaultValue.Z*ones(size(struct.Z));

        case 'symmMatrix'
            struct.XX = defaultValue.XX*ones(size(struct.XX));
            struct.XY = defaultValue.XY*ones(size(struct.XY));
            struct.XZ = defaultValue.XZ*ones(size(struct.XZ));
            struct.YY = defaultValue.YY*ones(size(struct.YY));
            struct.YZ = defaultValue.YZ*ones(size(struct.YZ));
            struct.ZZ = defaultValue.ZZ*ones(size(struct.ZZ));

        otherwise
            error(['Unknown type of variable ' type]) 
    end
end

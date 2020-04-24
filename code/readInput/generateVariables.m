function system = generateVariables(system)
    % Generate structures for solution variables
    
    controlInfo = system.input.control.info;
    geometryInfo = system.input.geometry.info;
    solverInfo = system.solver.info;
    
    for i = 1:solverInfo.nVariables
        % Generate variables substructures
        system.solver.variables.(solverInfo.variables{i}).name = solverInfo.variables{i};
        
        tVariableI = system.solver.variables.(solverInfo.variables{i});
        % Assign type (scalar, vector, ...) to variables
        switch tVariableI.name
            case {'density','energy'}
                tVariableI.type = 'scalar';
                
            case {'velocity','heatFlux'}
                tVariableI.type = 'vector';
                
            case 'stressTensor'
                 tVariableI.type = 'symmMatrix';
                 
            otherwise
                warning(['Unknown variable ' tVariableI])
                system.error.message = 'Unknown variable';
                return
        end
        
        % Matrices containing solution variables fields, depending on
        % chosen time scheme
        switch controlInfo.timeScheme
            case 'EulerForward'
                tVariableI.field.n = generateVariablesFields(tVariableI.type, geometryInfo);
                tVariableI.field.nM1 = tVariableI.field.n;
                
            otherwise
                system.error.message = 'Unknown type of time scheme';
                error(['Unknown type of time scheme ' sovlerInfo.timeScheme ...
                         '. Check system/control file'])
        end

        % Store variables initial fields back into system
        system.solver.variables.(solverInfo.variables{i}) = tVariableI;
    end
end

% ----- Local function generateVariablesFields -----
function struct = generateVariablesFields(type, geometryInfo)
    % Generate variable fields according to the type of the variable
    
%     struct = [];
    switch type
        case 'scalar'
            struct = zeros(geometryInfo.nCellsX, geometryInfo.nCellsY, geometryInfo.nCellsZ);

        case 'vector'
            struct.X = zeros(geometryInfo.nCellsX, geometryInfo.nCellsY, geometryInfo.nCellsZ);
            struct.Y = struct.X;
            struct.Z = struct.X;

        case 'symmMatrix'
            struct.XX = zeros(geometryInfo.nCellsX, geometryInfo.nCellsY, geometryInfo.nCellsZ);
            struct.XY = struct.XX;
            struct.XZ = struct.XX;
            struct.YY = struct.XX;
            struct.YZ = struct.XX;
            struct.ZZ = struct.XX;

        otherwise
            error(['Unknown type of variable ' type]) 
    end
end


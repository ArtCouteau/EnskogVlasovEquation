function system = generateVariables(system)
    % Generate structures for solution variables
    
    controlInfo = system.input.control.info;
    geometryInfo = system.input.geometry.info;
    solverInfo = system.solver.info;
    
    for iNV = 1:solverInfo.nVariables
        % Generate variables substructures
        system.solver.variables.(solverInfo.variables{iNV}).name = solverInfo.variables{iNV};
        
        tVariableI = system.solver.variables.(solverInfo.variables{iNV});
        % Assign type (scalar, vector, ...) to variables
        switch tVariableI.name
            case {'density','energy'}
                tVariableI.type = 'scalar';
                tVariableI.numelem = 1;
                
            case {'velocity','heatFlux'}
                tVariableI.type = 'vector';
                tVariableI.numelem = 3;
                
            case 'stressTensor'
                 tVariableI.type = 'symmMatrix';
                tVariableI.numelem = 6;
                 
            otherwise
                warning(['Unknown variable ' tVariableI])
                system.error.message = 'Unknown variable';
                return
        end
        
        % Matrices containing solution variables fields
        for jTF = 1:numel(controlInfo.schemes.timeFields)
            tVariableI.field.(controlInfo.schemes.timeFields{jTF}) = ...
                generateVariablesFields(tVariableI.type, geometryInfo);
        end
        
        % Store variables initial fields back into system
        system.solver.variables.(solverInfo.variables{iNV}) = tVariableI;
    end
    
    % Generate solution variable
    system = generateSolutionVariable(system);
end

% ----- Local function generateVariablesFields -----
function struct = generateVariablesFields(type, geometryInfo)
    % Generate variable fields according to the type of the variable
    
    switch type
        case 'scalar'
            struct = zeros(geometryInfo.nPoints, 1);

        case 'vector'
            struct.X = zeros(geometryInfo.nPoints, 1);
            struct.Y = struct.X;
            struct.Z = struct.X;

        case 'symmMatrix'
            struct.XX = zeros(geometryInfo.nPoints, 1);
            struct.XY = struct.XX;
            struct.XZ = struct.XX;
            struct.YY = struct.XX;
            struct.YZ = struct.XX;
            struct.ZZ = struct.XX;

        otherwise
            error(['Unknown type of variable ' type]) 
    end
end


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
                
            case {'velocity','heatFlux'}
                tVariableI.type = 'vector';
                
            case 'stressTensor'
                 tVariableI.type = 'symmMatrix';
                 
            otherwise
                warning(['Unknown variable ' tVariableI])
                system.error.message = 'Unknown variable';
                return
        end
        
        % Assign equations to variables
        tVariableI.equation = system.solver.info.equations{iNV};
        
        % Matrices containing solution variables fields
        for jTF = 1:numel(controlInfo.schemes.temporal.timeFields)
            tVariableI.field.(controlInfo.schemes.temporal.timeFields{jTF}) = ...
                generateVariablesFields(tVariableI.type, controlInfo, geometryInfo);
        end
        
        % Store variables initial fields back into system
        system.solver.variables.(solverInfo.variables{iNV}) = tVariableI;
    end
end

% ----- Local function generateVariablesFields -----
function struct = generateVariablesFields(type, controlInfo, geometryInfo)
    % Generate variable fields according to the type of the variable
    
    switch controlInfo.solver.dimensions
        case '1D'
            switch type
                case 'scalar'
                    struct = zeros(geometryInfo.nPoints, 1);

                case 'vector'
                    struct.X = zeros(geometryInfo.nPoints, 1);

                case 'symmMatrix'
                    struct.XX = zeros(geometryInfo.nPoints, 1);

                otherwise
                    error(['Unknown type of variable ' type]) 
            end
            
        case '2D'
            switch type
                case 'scalar'
                    struct = zeros(geometryInfo.nPoints, 1);

                case 'vector'
                    struct.X = zeros(geometryInfo.nPoints, 1);
                    struct.Y = struct.X;

                case 'symmMatrix'
                    struct.XX = zeros(geometryInfo.nPoints, 1);
                    struct.XY = struct.XX;
                    struct.YY = struct.XX;

                otherwise
                    error(['Unknown type of variable ' type]) 
            end
            
        case '3D'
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
            
        otherwise
            error(['Unknow number of dimensions ' controlInfo.solver.dimensions])
    end
end


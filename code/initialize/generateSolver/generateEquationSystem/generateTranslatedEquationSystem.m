function system = generateTranslatedEquationSystem(system)
    % Generate system of equations from translation
    
    geometryInfo = system.input.geometry.info;
    equations = system.solver.interpretor.equations;
    
    % Store system of equations info back into system
    system.solver.equationSystem.system = @buildEquationSystem;
    
    function solution = buildEquationSystem(iterSV)
        % Build the system of equation
        
        fieldNamesEq = fieldnames(equations);
        for iEq = 1:numel(fieldNamesEq)
            solution((iEq-1)*geometryInfo.nPoints + 1:iEq*geometryInfo.nPoints) = ...
                equations.(fieldNamesEq{iEq}).function(iterSV);
        end
    end
end

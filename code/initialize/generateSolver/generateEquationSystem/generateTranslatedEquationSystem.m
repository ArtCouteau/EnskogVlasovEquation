function system = generateTranslatedEquationSystem(system)
    % Generate system of equations from translation
    
    nPoints = system.input.geometry.info.nPoints;
    equations = system.solver.interpretor.equations;
    
    if (numel(fieldnames(equations)) ~= numel(system.solver.info.equations))
        error(['The number of equations given to the interpretor (' ...
            num2str(numel(fieldnames(equations))) ') is not equal to the number of equations' ...
            ' for solver ' system.input.control.info.solver.name ...
            ' (expected ' num2str(numel(system.solver.info.equations)) ')'])
    end
    
    % Store system of equations info back into system
    system.solver.equationSystem.functionSystem = @buildEquationSystem;
    
    function solution = buildEquationSystem(system, iterSV)
        solution = zeros(nPoints*system.solver.info.nVariables,1);
        
        % Build the system of equation
        fieldNamesEq = fieldnames(equations);
        for iEq = 1:numel(fieldNamesEq)
            solution((iEq-1)*nPoints + 1:iEq*nPoints) = ...
                equations.(fieldNamesEq{iEq}).function(system, iterSV);
        end
    end
end

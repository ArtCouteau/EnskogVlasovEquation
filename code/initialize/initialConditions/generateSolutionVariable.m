function system = generateSolutionVariable(system)
    % Generates the solution variable, containing all variables having a
    % conservation equation
    
    controlInfo = system.input.control.info;
    geometryInfo = system.input.geometry.info;
    
    % Selection of variables in solution variable
    switch controlInfo.solver
        case '1stOrder'
            system.solver.equations.solutionVariable.variables = ...
                {'density','velocity','energy'};
        
        otherwise
            warning('Unknown type of solver. Check control file')
            system.error.message = 'Unknown type of solver';
            return
    end
    
    solVariable = system.solver.equations.solutionVariable;
    
    solVariable.numelem = 0;
    for iSV = 1:numel(solVariable.variables)
        solVariable.numelem = solVariable.numelem + system.solver.variables.(solVariable.variables{iSV}).numelem;
    end
    
    for iTF = 1:numel(controlInfo.schemes.timeFields)
        solVariable.field.(controlInfo.schemes.timeFields{iTF}) = ...
            zeros(solVariable.numelem*geometryInfo.nPoints,1);
    end
    
    % Store solution variable info back into system
    system.solver.equations.solutionVariable = solVariable;
end

function system = solveEquationSystem(system)
    % Solve the system of equations
    
    solVar = system.solver.equations.solutionVariable;
    
    % Create temporary copy of fields at time (n)
    tSolVarN = solVar.field.n;
    
    % TEST
    for i = 1:length(tSolVarN)
        solVar.field.n(i) = solVar.field.n(i) + 0.1;
    end
    % END TEST
    
    % Replace fields at time (n-1) by temporary copy
    solVar.field.nM1 = tSolVarN;
    
    % Store solution variable updated value back into system
    system.solver.equations.solutionVariable = solVar;
end

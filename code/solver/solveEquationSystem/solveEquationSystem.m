function system = solveEquationSystem(system)
    % Solve the system of equations
    
    solVar = system.solver.equationSystem.solutionVariable;
    
    % fsolve options
    options = optimset('Display','iter','MaxFunEvals',20000); %
    
    solVar.field = ...
        fsolve(@(x)system.solver.equationSystem.functionSystem(system, x), solVar.field, options);
    
    % Store solution variable updated value back into system
    system.solver.equationSystem.solutionVariable = solVar;
end

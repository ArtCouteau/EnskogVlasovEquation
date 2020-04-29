function system = generateSolver(system)
    % Generate solver structures
    
    % Generate solution variable
    system = generateSolutionVariable(system);
    
    % Generate system of equations
    system = generateEquationSystem(system);
end

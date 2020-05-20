function system = generateEquationSystem(system)
    % Read equations from files and construct the system of discretized
    % equations based on selected temporal and spatial schemes
    
    % Read equations
    system = readEquations(system);
    
    % Inititialize translator
    system = initializeTranslator(system);
    
    % Translate equations (from string to function calls)
    system = translateEquations(system);
    
    % Build system of equations
    system = generateTranslatedEquationSystem(system);

    % BE H-A-P-P-Y
end

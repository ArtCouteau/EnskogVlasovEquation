function system = initializeTranslator(system)
    % Initialize equation translator

    % Create the dictionary
    system = listElementsTranslator(system);
    
    % Associate the dictionary entries to functions
    system = associateElementsTranslator(system);
end

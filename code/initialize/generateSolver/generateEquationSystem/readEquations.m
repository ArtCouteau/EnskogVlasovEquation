function system = readEquations(system)
    % Read the equations file
    
    controlInfo = system.input.control.info;
    
    % Reads XML equations file
    interpretor = [];
    interpretor = readXMLFile(interpretor, [system.mainPath '\system\equations\' ...
        controlInfo.solver.order '\' controlInfo.solver.dimensions '\equations.xml']);
    
    % Store equations info back into system
    system.solver.interpretor = interpretor;
end

function out = returnIterSVField(system, iterSV, varName)
    % Return the the subfield of the solution variable iteration
    % corresponding to varName
    
    geometryInfo = system.input.geometry.info;
    solVar = system.solver.equationSystem.solutionVariable;
    
    display1DWarnings(system, 'read vector subfields')
    
    switch system.solver.variables.(varName).type
        case 'scalar'
            out = iterSV(solVar.idxVariable.(varName):solVar.idxVariable.(varName) + geometryInfo.nPoints - 1);
        case 'vector'
            out = iterSV(solVar.idxVariable.(varName).X:solVar.idxVariable.(varName).X + geometryInfo.nPoints - 1);
        case 'symmMatrix'
            out = iterSV(solVar.idxVariable.(varName).XX:solVar.idxVariable.(varName).XX + geometryInfo.nPoints - 1);
    end
end
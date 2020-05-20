function out = returnIterSVField(system, iterSV, varName, varargin)
    % Return the the subfield of the solution variable iteration
    % corresponding to varName
    
    geometryInfo = system.input.geometry.info;
    solVar = system.solver.equationSystem.solutionVariable;
    
    % Scalar
    if (isempty(varargin))
        out = iterSV(solVar.idxVariable.(varName):solVar.idxVariable.(varName) + geometryInfo.nPoints - 1);
    % Non scalar -> NEEDS IDX FOR SUB FIELDS
    else
        error('not implemented')
    end
end
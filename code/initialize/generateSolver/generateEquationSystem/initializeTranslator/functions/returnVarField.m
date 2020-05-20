function out = returnVarField(system, varName, timeField, varargin)
    % Return the field of the variable, or sub field in case the variable
    % is non-scalar
    
    variable = system.solver.variables.(varName);
    
    if (~(strcmp(control.info.solver.dimensions, '1D')))
        error('Problem with 2D/3D here')
    end
    
    switch variable.type
        case 'scalar'
            out = variable.field.(timeField);
        case 'vector'
            error('not implemented')
    end
end
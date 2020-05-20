function out = returnParameter(system, paramName)
    % Return value of the parameter
    
    out = system.input.constants.parameters.(paramName);
end

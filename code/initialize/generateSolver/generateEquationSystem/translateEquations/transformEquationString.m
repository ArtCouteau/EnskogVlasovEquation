function eqString = transformEquationString(system, eqString, varName)
    % Transform the equation string to make it readable by
    % constructFunction
    
    % Remove white spaces
    eqString(strfind(eqString, ' ')) = [];
    
    % Checking for unknown elements
    checkEqString = eqString;
    checkEqString = strrep(checkEqString, 'ddt[', '(');
    checkEqString = strrep(checkEqString, 'ddx[', '(');
    checkEqString = strrep(checkEqString, 'ddxx[', '(');
    checkEqString = strrep(checkEqString, ']', ')');
    
    % Transform variable names
    fieldNamesV = fieldnames(system.solver.variables);
    for iV = 1:numel(fieldNamesV)
        eqString = strrep(eqString, fieldNamesV{iV}, ['variable.' fieldNamesV{iV}]);
        checkEqString = strrep(checkEqString, fieldNamesV{iV}, '1');
    end
    
    % Transform parameters names
    fieldNamesP = fieldnames(system.input.constants.parameters);
    for iP = 1:numel(fieldNamesP)
        eqString = strrep(eqString, fieldNamesP{iP}, ['parameter.' fieldNamesP{iP}]);
        checkEqString = strrep(checkEqString, fieldNamesP{iP}, '1');
    end
    
    % Transform functions (only Y0 for now) names
    eqString = strrep(eqString, 'Y0', 'Y0(variable.density)');
    checkEqString = strrep(checkEqString, 'Y0', '1');
    
    % Transform operators into element-wise operators
    eqString = strrep(eqString, '*', '.*');
    eqString = strrep(eqString, '/', './');
    eqString = strrep(eqString, '^', '.^');
    
    try
        test = eval(checkEqString);
    catch
        error(['Error in equation interpretor for ' varName ' equation:' ...
                ' unknown elements, check variables and parameters are all defined.'])
    end
end

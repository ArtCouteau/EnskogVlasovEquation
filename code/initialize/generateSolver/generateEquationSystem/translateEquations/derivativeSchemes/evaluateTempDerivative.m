function result = evaluateTempDerivative(system, iterSV, eqSubString, varName)
    % Evaluate the temporal derivative based on selected scheme

    controlInfo = system.input.control.info;
    
    % Assign variable value
    display1DWarnings(system, 'Reading subfields of non scalar variable')
    fieldNamesV = fieldnames(system.solver.variables);
    for iV = 1:numel(fieldNamesV)
        if (~(isempty(strfind(eqSubString, fieldNamesV{iV}))))
            switch system.solver.variables.(fieldNamesV{iV}).type
                case 'scalar'
                    variable.(fieldNamesV{iV}) = ...
                        system.solver.variables.(fieldNamesV{iV}).field.n;
                    
                case 'vector'
                    variable.(fieldNamesV{iV}) = ...
                        system.solver.variables.(fieldNamesV{iV}).field.n.X;
                    
                case 'symmMatrix'
                    variable.(fieldNamesV{iV}) = ...
                        system.solver.variables.(fieldNamesV{iV}).field.n.XX;
            end
        end
    end
    
    eqSubString(strfind(eqSubString,'[')) = '(';
    eqSubString(strfind(eqSubString,']')) = ')';
    
    % Return result
    result = eval(eqSubString);
   
    function result = ddt(in)
        % Return the evaluation of the temporal derivative based on
        % selected scheme
        
        switch controlInfo.schemes.temporal.scheme
            case {'EulerForward','EulerBackward','Crank-Nicholson'}
                result = (1/controlInfo.deltaT)* ...
                    (returnIterSVField(system, iterSV, varName) - in);

            otherwise
                error(['Unknown type of time scheme ' ...
                       controlInfo.schemes.temporal.scheme...
                       '. Check system/control file'])
        end
    end
end

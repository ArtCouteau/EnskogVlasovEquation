function func = constructFunction(system, eqString, varName)
    % Construct function from translation information and selected schemes
    
    controlInfo = system.input.control.info;
    eqName = system.solver.variables.(varName).equation;
    
    func = @equationFunction;
    
    function result = equationFunction(system, iterSV)
        % Return result as the sum of temporal derivative and explicit and
        % implicit contributions
        
        switch system.solver.interpretor.equations.(eqName).type
            case 'conservation'
                idx = findTempDer(eqString);
                result = ...
                    evaluateTempString(system, iterSV, eqString(1:idx-1)) + ...
                    evaluateSpatialString(system, iterSV, eqString(idx+1:end));
                
            case 'constitutive'
                result = evaluateSpatialString(system, iterSV, eqString);
                
            otherwise
                error(['Unknown type of equation ' ...
                       system.solver.interpretor.equations.(eqName).type ...
                       ' in ' varName ' equation.'])
        end
    end

    function result = evaluateTempString(system, iterSV, eqSubString)
        % Return the evaluation of the temporal derivative in the equation
        
        switch controlInfo.solver.timeEvolution
            case 'steadyState'
                result = 0;
            case 'transient'
                result = evaluateTempDerivative(system, iterSV, eqSubString, varName);
            otherwise
                error(['Unknown timeEvolution type ' ...
                    controlInfo.solver.timeEvolution ...
                    '. Check control file'])
        end
    end

    function result = evaluateSpatialString(system, iterSV, eqSubString)
        % Return the evaluation of the spatial part of the equation, as the
        % sum of implicit and explicit contributions
               
        switch controlInfo.solver.timeEvolution
            case 'steadyState'
                result = evaluateSpatialDerivative(system, iterSV, eqSubString, varName, 'nP1');
            case 'transient'
                switch controlInfo.schemes.temporal.scheme
                    case 'EulerForward'
                        result = evaluateSpatialDerivative(system, iterSV, eqSubString, varName, 'n');
                        
                    case 'EulerBackward'
                        result = evaluateSpatialDerivative(system, iterSV, eqSubString, varName, 'nP1');

                    case 'Crank-Nicholson'
                        result = ...
                            0.5*evaluateSpatialDerivative(system, iterSV, eqSubString, varName, 'nP1') + ...
                            0.5*evaluateSpatialDerivative(system, iterSV, eqSubString, varName, 'n');
                        
                    otherwise
                        error(['Unknown type of time scheme ' ...
                               controlInfo.schemes.temporal.scheme...
                               '. Check system/control file'])
                end
                    
            otherwise
                error(['Unknown timeEvolution type ' ...
                    controlInfo.solver.timeEvolution ...
                    '. Check control file'])
        end
        
        % Correction of BC
        result = correctionBC(system, iterSV, result);
    end

    function result = correctionBC(system, iterSV, result)
        % Correct the BC according to selected schemes 
        
        display1DWarnings(system, 'BC')
        
        iterSVField = returnIterSVField(system, iterSV, varName);
        nPoints = system.input.geometry.info.nPoints;
        switch system.solver.variables.(varName).boundaries.bottom.type
            case 'fixedValue'
                result(1) = iterSVField(1) - ...
                    system.solver.variables.(varName).boundaries.bottom.value;
                
            case 'zeroGradient'
                result(1) = iterSVField(1) - iterSVField(2);
        end

        switch system.solver.variables.(varName).boundaries.top.type
            case 'fixedValue'
                result(nPoints) = iterSVField(nPoints) - ...
                    system.solver.variables.(varName).boundaries.top.value;
            
            case 'zeroGradient'
                result(nPoints) = iterSVField(nPoints) - iterSVField(nPoints-1);
        end
    end

    function idx = findTempDer(eqSubString)
        % Return index of operator after time derivative
        
        tempDerIdx = strfind(eqSubString, 'ddt[');
        
        if (numel(tempDerIdx) < 1)
            error(['Expected to find a temporal derivative in ' ...
                   varName ' conservation equation.'])
        elseif (numel(tempDerIdx) > 1)
            error(['Expected only a single temporal derivative in ' ...
                   varName ' conservation equation.'])
        end
            
        spatDerIdx = sort([strfind(eqSubString, 'ddx[') ...
                       strfind(eqSubString, 'ddxx[')]);
                   
        if (any((tempDerIdx < spatDerIdx) == 0))
            error(['Expected the temporal derivative in ' ...
                   varName ' conservation equation to be in first position'])
        end
        
        % Return index after the first ']' coding for the + operator
        endDerIdx = strfind(eqSubString, ']');
        idx = endDerIdx(1) + 1;
    end
end

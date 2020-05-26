function func = constructFunction(system, eqString, varName)
    % Construct function from translation information and selected schemes
    
    controlInfo = system.input.control.info;
    
    func = @equationFunction;
    
    function result = equationFunction(system, iterSV)
        % Return result as the sum of temporal derivative and explicit and
        % implicit contributions
        
        subFunctions = findSubFunctions(eqString);
        
        if (subFunctions.bool)
            if (~strcmp(eqString(subFunctions.idxPair(1).idx(1):subFunctions.idxPair(1).idx(1)+3), 'ddt['))
                error(['Error in equation interpretor for ' varName ' equation:' ...
                    ' the temporal derivative should appear first.'])
            end

            result = ...
                evaluateTempString(system, iterSV, eqString(1:subFunctions.idxPair(1).idx(2))) + ...
                evaluateSpatialString(system, iterSV, eqString(subFunctions.idxPair(1).idx(2)+2:end));
        else
            error(['Error in equation interpretor for ' varName ' equation:' ...
                   ' expected to find temporal derivative.'])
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

    function subFunction = findSubFunctions(eqSubString)
        % Check if cSS contains a sub function (derivative) and give
        % start and end indexes of the first level of subFunctions
        
        SF.idx = sort([strfind(eqSubString, 'ddt[') ...
                       strfind(eqSubString, 'ddx[') ...
                       strfind(eqSubString, 'ddxx[') ...
                       strfind(eqSubString, ']')]);
        
        if (isempty(SF.idx))
            subFunction.bool = 0;
            return
        elseif (mod(numel(SF.idx),2) ~= 0)
            error('Translation error: odd number of subfunction indicators')
        else
            % Obtain pair of indices for each subFunction on the first
            % level of eqSubString
            subFunction.bool = 1;
            
            SF.start = ones(size(SF.idx));
            endSF = strfind(eqSubString, ']');
            for iESF = 1:numel(SF.start)
                if(ismember(SF.idx(iESF), endSF))
                    SF.start(iESF) = 0;
                end
            end
            
            SF.level = ones(size(SF.idx));
            lvl = 1;
            for iSF = 1:numel(SF.idx)
                SF.level(iSF) = lvl;
                if (iSF ~= numel(SF.idx))
                    if ((SF.start(iSF)) && (SF.start(iSF+1)))
                        lvl = lvl + 1;
                    elseif ((~(SF.start(iSF))) && (~(SF.start(iSF+1))))
                        lvl = lvl - 1;
                    end
                end
            end
            
            levelPairs = SF.idx(SF.level == 1);
            for iLP = 1:numel(levelPairs)/2
                subFunction.idxPair(iLP).idx = ...
                    [levelPairs(2*iLP - 1) levelPairs(2*iLP)];
            end
        end
    end
end

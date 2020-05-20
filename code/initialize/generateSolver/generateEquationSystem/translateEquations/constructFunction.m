function func = constructFunction(system, codedString)
    % Construct function from translation information and selected schemes
    
    translator = system.solver.interpretor.translator;
    controlInfo = system.input.control.info;
    
    func = @equationFunction;
    
    function result = equationFunction(iterSV)
        % Return the fully discretized equation as a function of the
        % solution variable at time n
        
        % Evaluate temporal derivative
%         tempDer = findSubFunction(codedString);
%         if (codedString(tempDer.idxPair(1)) == translator.elements.ddt.codeDic)
%             if (strcmp(controlInfo.solver.timeEvolution, 'steadyState'))
%                 resultTempDer = 0;
%             else
%                 resultTempDer = (1/system.input.control.info.deltaT)* ...
%                     evaluateSubFunctionLevel(iterSV, codedString(tempDer.idxPair(1):tempDer.idxPair(2), 'n')) - ...
%                     evaluateSubFunctionLevel(iterSV, codedString(tempDer.idxPair(1):tempDer.idxPair(2), 'nM1'));
%             end
%         else
%             error('The temporal derivative should appear first in the equation string')
%         end
            
        % Evaluate the sum of implicit and explicit parts
        result = evaluateSubFunctionLevel(iterSV, codedString, 'n');
    end

    function result = evaluateSubFunctionLevel(iterSV, codedSubString, timeField)
        % Return the result of operations of functions of the same
        % level: ex A*(B + C) + D, recursive if subfunctions are found
        
        subFunction = findSubFunction(codedSubString);
        if (~(subFunction.bool))
            result = evaluateBasicOperations(iterSV, codedSubString, timeField);
        else
            idxSF = subFunction.idxPair;
            if(idxSF(1) == 1)
                if (idxSF(2) == numel(codedSubString))
                    result = translator.functions{codedSubString(idxSF(1))}...
                        (system, ...
                         evaluateSubFunctionLevel(iterSV, codedSubString(2:end-1), timeField));
                else
                    result = translator.functions{codedSubString(idxSF(2)+1)}...
                        (translator.functions{codedSubString(idxSF(1))}...
                            (system, ...
                             evaluateSubFunctionLevel(iterSV, codedSubString(2:idxSF(2)-1), timeField)), ...
                         evaluateSubFunctionLevel(iterSV, codedSubString(idxSF(2)+2:end), timeField), ...
                         translator.elements.(translator.codeDic{codedSubString(idxSF(2)+1)}).string);
                end
            else
                if (idxSF(2) == numel(codedSubString))
                    result = translator.functions{codedSubString(idxSF(1)-1)}...
                        (evaluateBasicOperations(iterSV, codedSubString(1:idxSF(1)-2), timeField), ...
                         translator.functions{codedSubString(idxSF(1))}...
                            (system, ...
                             evaluateSubFunctionLevel(iterSV, codedSubString(idxSF(1)+1:end-1), timeField)), ...
                         translator.elements.(translator.codeDic{codedSubString(idxSF(1)-1)}).string);
                else
                    % Check priority of operators before and after sub function
                    if (translator.elements.(translator.codeDic{codedSubString(idxSF(1)-1)}).priority)
                        result = translator.functions{codedSubString(idxSF(2)+1)}...
                            (evaluateSubFunctionLevel(iterSV, codedSubString(1:idxSF(2)), timeField), ...
                             evaluateSubFunctionLevel(iterSV, codedSubString(idxSF(2)+2:end), timeField), ...
                             translator.elements.(translator.codeDic{codedSubString(idxSF(2)+1)}).string);
                    else
                        result = translator.functions{codedSubString(idxSF(1)-1)}...
                            (evaluateBasicOperations(iterSV, codedSubString(1:idxSF(1)-2), timeField), ...
                             translator.functions{codedSubString(idxSF(2)+1)}...
                                (translator.functions{codedSubString(idxSF(1))}...
                                    (system, ...
                                     evaluateSubFunctionLevel(iterSV, codedSubString(idxSF(1)+1:idxSF(2)-1), timeField)), ...
                                 evaluateSubFunctionLevel(iterSV, codedSubString(idxSF(2)+2:end), timeField), ...
                                 translator.elements.(translator.codeDic{codedSubString(idxSF(2)+1)}).string), ...
                             translator.elements.(translator.codeDic{codedSubString(idxSF(1)-1)}).string);
                    end
                end
            end
        end 
    end

    function result = evaluateBasicOperations(iterSV, codedSubString, timeField)
        % Return the result of the basic operations:
        % (Var/Param/Num) (op) (V/P/N) (op) (V/P/N) ...
        
        if (mod(numel(codedSubString), 2) == 0)
            error('Basic operations string length is even')
        end
        
        if (numel(codedSubString) == 1)
            result = evaluateOperand(iterSV, codedSubString, timeField);
        elseif (numel(codedSubString) == 3)
            result = translator.functions{codedSubString(2)}...
                (evaluateOperand(iterSV, codedSubString(1), timeField), ...
                 evaluateOperand(iterSV, codedSubString(3), timeField), ...
                 translator.elements.(translator.codeDic{codedSubString(2)}).string);
        else
            % Find next low priority operator (+ or -)
            idxLPO = 2;
            while ((translator.elements.(translator.codeDic{codedSubString(idxLPO)}).priority) ...
                && (idxLPO < numel(codedSubString)-1))
                idxLPO = idxLPO + 2;
            end
            
            result = translator.functions{codedSubString(idxLPO)}...
                    (evaluateBasicOperations(iterSV, codedSubString(1:idxLPO-1), timeField), ...
                     evaluateBasicOperations(iterSV, codedSubString(idxLPO+1:end), timeField), ...
                     translator.elements.(translator.codeDic{codedSubString(idxLPO)}).string);
        end
    end

    function result = evaluateOperand(iterSV, codeDicEntry, timeField)
        % Evaluate the operand coded by codeDicEntry. Return a variable,
        % parameter or number
        
        % Return variable
        if (strcmp(translator.elements.(translator.codeDic{codeDicEntry}).type,'variable'))
            if ((strcmp(controlInfo.solver.timeEvolution, 'steadyState')) || (strcmp(timeField, 'n')))
                result = returnIterSVField(system, iterSV, translator.codeDic{codeDicEntry});
            else
                result = ...
                    translator.functions{codeDicEntry}(system, translator.codeDic{codeDicEntry}, timeField);
            end
            
        % Return parameter
        elseif (strcmp(translator.elements.(translator.codeDic{codeDicEntry}).type,'parameter'))
            result = translator.functions{codeDicEntry}(system, translator.codeDic{codeDicEntry});
            
        % Return number
        elseif (strcmp(translator.elements.(translator.codeDic{codeDicEntry}).type,'number'))
            result = translator.functions{codeDicEntry}...
                (translator.elements.(translator.codeDic{codeDicEntry}).string);
            
        else
            error(['Unknown type of entry n°' codeDicEntry ' in translator'])
        end
    end

    function subFunction = findSubFunction(codedEq)
        % Check if cSS contains a sub function (parenthesis or derivative)
        % and give start and end indexes and the level of subFunctions
        % CAN BE OPTIMIZED SINCE ONLY FIRST INDEX PAIR IS NEEDED NOW
        
        SF.index = []; SF.start = [];
        subFunction.bool = 0;
        for iCE = 1:numel(codedEq)
            if (strcmp(translator.elements.(translator.codeDic{codedEq(iCE)}).type,'subFuncStart'))
                subFunction.bool = 1;
                SF.index = [SF.index; iCE];
                SF.start = [SF.start; 1];
            elseif (strcmp(translator.elements.(translator.codeDic{codedEq(iCE)}).type, 'subFuncEnd'))
                SF.index = [SF.index; iCE];
                SF.start = [SF.start; 0];
            end
        end
        
        if (mod(numel(SF.index),2) ~= 0)
            error('Translation error: odd number of subfunction indicators')
        elseif (~(subFunction.bool))
            return
        else
            SF.level = ones(numel(SF.index), 1);
            lvl = 1;
            for iSF = 1:numel(SF.index)
                SF.level(iSF) = lvl;
                if (iSF ~= numel(SF.index))
                    if ((SF.start(iSF)) && (SF.start(iSF+1)))
                        lvl = lvl + 1;
                    elseif ((~(SF.start(iSF))) && (~(SF.start(iSF+1))))
                        lvl = lvl - 1;
                    end
                end
            end
            
            levelPairs = SF.index(SF.level == 1);
            subFunction.idxPair = ...
                [levelPairs(1) levelPairs(2)];
        end
    end
end

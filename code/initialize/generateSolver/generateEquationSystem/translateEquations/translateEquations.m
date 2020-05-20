function system = translateEquations(system)
    % Translate equations form string to function calls
    
    eqVar = system.solver.interpretor.variables;
    equations = system.solver.interpretor.equations;
    
    fieldNamesEq = fieldnames(equations);
    for iEq = 1:numel(fieldNamesEq)
        eqString = equations.(fieldNamesEq{iEq}).equationStr;
        
        % Find variables
        fieldNamesEV = fieldnames(eqVar);
        for jEV = 1:numel(fieldNamesEV)
            translationIEq.variables.(fieldNamesEV{jEV}) = ...
                strfind(eqString, fieldNamesEV{jEV});
        end
        
        % Transform the equation string in a code
        [system.solver.interpretor.translator, translationIEq] = ...
            codeEquation(system.solver.interpretor.translator, eqString, fieldNamesEq{iEq});
    
        % Store translation info back into system
        system.solver.interpretor.equations.(fieldNamesEq{iEq}).translation = translationIEq;
        
        % Equation translation to a function f@(x), with x the vector
        % solution (variable at time (n+1))
        system.solver.interpretor.equations.(fieldNamesEq{iEq}).function = ...
            constructFunction(system, ...
                system.solver.interpretor.equations.(fieldNamesEq{iEq}).translation.codedEq) ;
    end
end

% ----- Local function codeEquation -----
function [translator, struct] = codeEquation(translator, eqString, eqName)
    % Read equation string to find all elements, such as derivatives,
    % operations, parameters ...
    
    % Find all elements in the equation
    fieldNamesET = fieldnames(translator.elements);
    numElemEq = 0;
    for iET = 1:numel(fieldNamesET)
        elements.(fieldNamesET{iET}) = ...
            strfind(eqString, translator.elements.(fieldNamesET{iET}).string);
        numElemEq = numElemEq + numel(elements.(fieldNamesET{iET}));
    end
    
    % Organize all elements in the right order
    fieldNamesEE = fieldnames(elements);
    codedEq = zeros(numElemEq, 1);
    idxEqStr = 1; idxEqElem = 1;
    while (idxEqStr <= numel(eqString))
        foundElemInTransl = 0;
        for iD = 1:numel(fieldNamesEE)
            if (ismember(idxEqStr, elements.(fieldNamesEE{iD})))
                codedEq(idxEqElem) = translator.elements.(fieldNamesEE{iD}).codeDic;
                idxEqStr = idxEqStr + translator.elements.(fieldNamesEE{iD}).size;
                idxEqElem = idxEqElem + 1;
                foundElemInTransl = 1;
                break
            end
        end
        
        if (~(foundElemInTransl))
            error(['Equation translation error. Unknown element at position ' ...
                num2str(idxEqStr) ' in equation ' eqName ...
                '. Make sure all variables and parameters are defined'])
        end
    end
        
    % Add dictionary entries for combined numbers, ex: '12' -> combine
    % '1' and '2' entry
    iCE = 1;
    while (iCE < numElemEq)
        if (strcmp(translator.elements.(translator.codeDic{codedEq(iCE)}).type, 'number'))
            newNumberEntry.code = codedEq(iCE);
            newNumberEntry.name = translator.codeDic{codedEq(iCE)};
            newNumberEntry.string = translator.elements.(translator.codeDic{codedEq(iCE)}).string;
            jCE = iCE + 1;
            if (strcmp(translator.elements.(translator.codeDic{codedEq(jCE)}).type, 'number'))
                while ((jCE <= numElemEq) && (strcmp(translator.elements.(translator.codeDic{codedEq(jCE)}).type, 'number')))
                    newNumberEntry.code = [newNumberEntry.code codedEq(jCE)];
                    newNumberEntry.name = strcat(newNumberEntry.name, ...
                        translator.codeDic{codedEq(jCE)});
                    newNumberEntry.string = strcat(newNumberEntry.string, ...
                        translator.elements.(translator.codeDic{codedEq(jCE)}).string);
                    jCE = jCE + 1;
                end

                % If the combined number does not already exist, add a
                % dictionary entry
                if (~(isfield(translator.elements, newNumberEntry.name)))
                    translator.elements.(newNumberEntry.name).string = newNumberEntry.string;
                    translator.elements.(newNumberEntry.name).size = numel(newNumberEntry.string);
                    translator.elements.(newNumberEntry.name).type = 'number';
                    translator.elements.(newNumberEntry.name).codeDic = ...
                        numel(translator.codeDic) + 1;
                    translator.functions{end+1} = @returnNumber;
                    translator.codeDic{end+1} = newNumberEntry.name;
                end
                
                % Replace the numbers by the combined entry in codedEq
                codedEq(iCE) = translator.elements.(newNumberEntry.name).codeDic;
                codedEq(iCE+1:jCE-1) = [];
                numElemEq = numElemEq - (jCE - iCE - 1);
            end
            iCE = jCE;
        end
        iCE = iCE + 1;
    end
    
    % Remove white spaces
    codedEq = codedEq(codedEq ~= translator.elements.space.codeDic);
    
    % Store elements and translatedEq info back into struct
    struct.elements = elements;
    struct.codedEq = codedEq;
end

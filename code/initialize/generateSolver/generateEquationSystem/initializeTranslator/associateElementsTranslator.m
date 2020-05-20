function system = associateElementsTranslator(system)
    % Associate each dictionary entry to a function
    
    % Create cell array of function handles FUNCTIONS that tells what to do
    % for each dictionary entry
    
    controlInfo = system.input.control.info;
    elem = system.solver.interpretor.translator.elements;
    
    % functions cell array generation
    functions = cell(numel(fieldnames(elem)), 1);
    
    % Operators
    opStr = {'plus','minus','times','divided'};
    for iOp = 1:numel(opStr)
        functions{elem.(opStr{iOp}).codeDic} = @returnOperator;
    end
    
    % Miscellaneous
    miscStr = {'endDer','rPar','space'};
    for iMi = 1:numel(miscStr)
        functions{elem.(miscStr{iMi}).codeDic} = @doNothing;
    end
    
    % Numbers
    numStr = {'zero','one','two','three','four','five','six','seven','eight','nine'};
    for iNu = 1:numel(numStr)
        functions{elem.(numStr{iNu}).codeDic} = @returnNumber;
    end
    
    % Variables (user defined)
    tVariables = system.solver.interpretor.variables;
    fieldNamesV = fieldnames(tVariables);
    for iV = 1:numel(fieldNamesV)
        functions{elem.(fieldNamesV{iV}).codeDic} = @returnVarField;
    end
    
    % Parameters (user defined)
    tParameters = system.solver.interpretor.parameters;
    fieldNamesP = fieldnames(tParameters);
    for iP = 1:numel(fieldNamesP)
        functions{elem.(fieldNamesP{iP}).codeDic} = @returnParameter;
    end
    
    % Sub functions
    % Parenthesis
    functions{elem.lPar.codeDic} = @returnInput;
        
    % Time discretization
    switch controlInfo.solver.timeEvolution
        case 'steadyState'
            functions{elem.ddt.codeDic} = @returnZero;
            
        case 'transient'
            switch controlInfo.schemes.temporal.scheme
                case 'EulerForward'
                    functions{elem.ddt.codeDic} = @eulerForward;
                case 'EulerBackward'
                    error('EulerBackward not implemented')
                case 'CrankNicholson'
                    error('CrankNicholson not implemented')
                otherwise
                    error(['Unknown temporal scheme ' controlInfo.schemes.temporal])
            end

        otherwise
            system.error.message = 'Unknown time evolution entry';
            error(['Unknown time evolution entry ' controlInfo.solver.timeEvolution ...
                ', check control file'])
    end
    
    % Spatial discretization - first order
    switch controlInfo.schemes.spatial.firstOrder
        case 'centered'
            functions{elem.ddx.codeDic} = @firstOrderCentered;
            
        case 'upwind'
            error('Not implemented')

        otherwise
            system.error.message = 'Unknown first order spatial scheme entry';
            error(['Unknown first order spatial scheme entry ' ...
                controlInfo.schemes.spatial.firstOrder ', check control file'])
    end
    
    % Spatial discretization - second order
    switch controlInfo.schemes.spatial.secondOrder
        case 'centered'
            functions{elem.ddxx.codeDic} = @secondOrderCentered;

        otherwise
            system.error.message = 'Unknown second order spatial scheme entry';
            error(['Unknown second order spatial scheme entry ' ...
                controlInfo.schemes.spatial.secondOrder ', check control file'])
    end
    
    % Store functions info back into system
    system.solver.interpretor.translator.functions = functions;
end

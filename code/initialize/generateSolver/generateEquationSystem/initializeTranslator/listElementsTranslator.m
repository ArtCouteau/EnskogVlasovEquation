function system = listElementsTranslator(system)
    % Initialize equation translator by listing all elements that can be
    % found in the equations
    
    % Operators
    elem.plus.string = '+'; elem.plus.size = numel('+'); elem.plus.type = 'operator'; elem.plus.priority = 0;
    elem.minus.string = '-'; elem.minus.size = numel('-'); elem.minus.type = 'operator'; elem.minus.priority = 0;
    elem.times.string = '*'; elem.times.size = numel('*'); elem.times.type = 'operator'; elem.times.priority = 1;
    elem.divided.string = '/'; elem.divided.size = numel('/'); elem.divided.type = 'operator'; elem.divided.priority = 1;
    
    % Miscellaneous
    elem.endDer.string = ']'; elem.endDer.size = numel(']'); elem.endDer.type = 'subFuncEnd';
    elem.lPar.string = '('; elem.lPar.size = numel('('); elem.lPar.type = 'subFuncStart';
    elem.rPar.string = ')'; elem.rPar.size = numel(')'); elem.rPar.type = 'subFuncEnd';
    elem.space.string = ' '; elem.space.size = numel(' '); elem.space.type = 'misc';
    
    % Numbers
    elem.zero.string = '0'; elem.zero.size = numel('0'); elem.zero.type = 'number';
    elem.one.string = '1'; elem.one.size = numel('1'); elem.one.type = 'number';
    elem.two.string = '2'; elem.two.size = numel('2'); elem.two.type = 'number';
    elem.three.string = '3'; elem.three.size = numel('3'); elem.three.type = 'number';
    elem.four.string = '4'; elem.four.size = numel('4'); elem.four.type = 'number';
    elem.five.string = '5'; elem.five.size = numel('5'); elem.five.type = 'number';
    elem.six.string = '6'; elem.six.size = numel('6'); elem.six.type = 'number';
    elem.seven.string = '7'; elem.seven.size = numel('7'); elem.seven.type = 'number';
    elem.eight.string = '8'; elem.eight.size = numel('8'); elem.eight.type = 'number';
    elem.nine.string = '9'; elem.nine.size = numel('9'); elem.nine.type = 'number';
    
    % Derivatives
    elem.ddt.string = 'ddt['; elem.ddt.size = numel('ddt['); elem.ddt.type = 'subFuncStart';
    elem.ddx.string = 'ddx['; elem.ddx.size = numel('ddx['); elem.ddx.type = 'subFuncStart';
    elem.ddxx.string = 'ddxx['; elem.ddxx.size = numel('ddxx['); elem.ddxx.type = 'subFuncStart';
    
    % Variables (user defined)
    tVariables = system.solver.interpretor.variables;
    fieldNamesV = fieldnames(tVariables);
    for iV = 1:numel(fieldNamesV)
        elem.(fieldNamesV{iV}).string = fieldNamesV{iV};
        elem.(fieldNamesV{iV}).size = numel(fieldNamesV{iV});
        elem.(fieldNamesV{iV}).type = 'variable';
    end
    
    % Parameters (user defined)
    tParameters = system.solver.interpretor.parameters;
    fieldNamesP = fieldnames(tParameters);
    for iP = 1:numel(fieldNamesP)
        elem.(fieldNamesP{iP}).string = fieldNamesP{iP};
        elem.(fieldNamesP{iP}).size = numel(fieldNamesP{iP});
        elem.(fieldNamesP{iP}).type = 'parameter';
    end
    
    % Creation of a code dictionary
    fieldNamesE = fieldnames(elem);
    codeDic = cell(numel(fieldNamesE), 1);
    for iE = 1:numel(fieldNamesE)
        elem.(fieldNamesE{iE}).codeDic = iE;
        codeDic{iE} = fieldNamesE{iE};
    end
    
    % Store elements list and code info back into system
    system.solver.interpretor.translator.elements = elem;
    system.solver.interpretor.translator.codeDic = codeDic;
end

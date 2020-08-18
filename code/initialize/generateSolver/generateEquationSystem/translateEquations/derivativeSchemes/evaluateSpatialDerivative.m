function result = evaluateSpatialDerivative(system, iterSV, eqSubString, varName, timeField)
    % Evaluate the spatial derivative part based on selected schemes
    
    controlInfo = system.input.control.info;
    nPoints = system.input.geometry.info.nPoints;
    eqName = system.solver.variables.(varName).equation;
    
    display1DWarnings(system, 'Grid spacing')
    dx = system.solver.mesh.deltaX;
    
    % Assign variables value
    display1DWarnings(system, 'Reading subfields of non scalar variable')
    fieldNamesV = fieldnames(system.solver.variables);
    for iV = 1:numel(fieldNamesV)
        if (~(isempty(strfind(eqSubString, fieldNamesV{iV}))))
            if (strcmp(timeField, 'nP1'))
                variable.(fieldNamesV{iV}) = ...
                    returnIterSVField(system, iterSV, fieldNamesV{iV});
            else
                % Exception for constitutive equations, return iterSV if
                % the variable is the one solved by the equation
                if ((strcmp(system.solver.interpretor.equations.(eqName).type, 'constitutive')) ...
                 && (strcmp(fieldNamesV{iV}, varName)))
                    variable.(fieldNamesV{iV}) = ...
                        returnIterSVField(system, iterSV, fieldNamesV{iV});
                else
                    switch system.solver.variables.(fieldNamesV{iV}).type
                        case 'scalar'
                            variable.(fieldNamesV{iV}) = ...
                                system.solver.variables.(fieldNamesV{iV}).field.(timeField);

                        case 'vector'
                            variable.(fieldNamesV{iV}) = ...
                                system.solver.variables.(fieldNamesV{iV}).field.(timeField).X;

                        case 'symmMatrix'
                            variable.(fieldNamesV{iV}) = ...
                                system.solver.variables.(fieldNamesV{iV}).field.(timeField).XX;
                    end
                end
            end
        end
    end
    
    % Assign parameters value
    fieldNamesP = fieldnames(system.input.constants.parameters);
    for iP = 1:numel(fieldNamesP)
        if (~(isempty(strfind(eqSubString, fieldNamesP{iP}))))
            parameter.(fieldNamesP{iP}) = ...
                system.input.constants.parameters.(fieldNamesP{iP});
        end
    end
    
    eqSubString(strfind(eqSubString,'[')) = '(';
    eqSubString(strfind(eqSubString,']')) = ')';
    
    % Return result
    result = eval(eqSubString);
    
    function result = ddx(in)
        % Return the evaluation of the first order derivative based on
        % selected scheme
        
        switch controlInfo.schemes.spatial.firstOrder
            case 'centered'
                result = firstOrderCentered(in);
                
            case 'upwind'
                result = upwindFirstOrder(in);
                
            case 'centered2ndOrder'
                result = firstOrderCentered2ndOrder(in);

            otherwise
                error(['Unknown type of spatial first order scheme ' ...
                       controlInfo.schemes.spatial.firstOrder...
                       '. Check system/control file'])
        end
    end

    function result = ddxx(in)
        % Return the evaluation of the second order derivative based on
        % selected scheme
        
        switch controlInfo.schemes.spatial.secondOrder
            case 'centered'
                result = secondOrderCentered(in);

            otherwise
                error(['Unknown type of spatial first order scheme ' ...
                       controlInfo.schemes.spatial.firstOrder...
                       '. Check system/control file'])
        end
    end 

    function result = firstOrderCentered(in)
        % Evaluate the first order derivative according to centered scheme
        
        % Discretization of the first order derivative
        result = zeros(nPoints, 1);
        result(2:nPoints-1) = (in(3:nPoints) - in(1:nPoints-2))*1/(2*dx);
        
        % BC correction
        display1DWarnings(system, 'BC')
        switch system.solver.variables.(varName).boundaries.bottom.type
            case 'periodic'
                result(1) = (in(2) - in(nPoints))*1/(2*dx);
                
            case 'noBC'
                result(1) = (-(3/2)*in(1) + 2*in(2) - (1/2)*in(3))*1/dx;
        end

        switch system.solver.variables.(varName).boundaries.top.type
            case 'periodic'
                result(nPoints) = (in(1) - in(nPoints-1))*1/(2*dx);
            
            case 'noBC'
                result(nPoints) = ((3/2)*in(nPoints) - 2*in(nPoints-1) ...
                                 + (1/2)*in(nPoints-2))*1/dx;
        end
    end

    function result = firstOrderCentered2ndOrder(in)
        % Evaluate the first order derivative according to centered scheme
        
        % Discretization of the first order derivative
        result = zeros(nPoints, 1);
        result(2) = ...
            ((-1/20)*in(6) + (1/3)*in(5) - in(4) + 2*in(3) - (13/12)*in(2) - (1/5)*in(1))/dx;
        result(3:nPoints-2) = ...
            (- in(5:nPoints)     + 8*in(4:nPoints-1) ...
             - 8*in(2:nPoints-3) + in(1:nPoints-4))*1/(12*dx);
         result(nPoints-1) = ...
             (  (1/5)*in(nPoints) + (13/12)*in(nPoints-1) - 2*in(nPoints-2) ...
               + in(nPoints-3) - (1/3)*in(nPoints-4) + (1/20)*in(nPoints-5))/dx;
        
        % BC correction
        display1DWarnings(system, 'BC')
        switch system.solver.variables.(varName).boundaries.bottom.type
            case 'periodic'
                result(1) = ...
                    (- in(3)         + 8*in(2) ...
                     - 8*in(nPoints) + in(nPoints-1))*1/(12*dx);
                result(2) = ...
                    (- in(4)   + 8*in(3) ...
                     - 8*in(1) + in(nPoints))*1/(12*dx);
                
            case 'noBC'
                result(1) = ...
                    ((1/5)*in(6) - (5/4)*in(5) + (10/3)*in(4) - 5*in(3) + 5*in(2) - (137/60)*in(1))/dx;
        end

        switch system.solver.variables.(varName).boundaries.top.type
            case 'periodic'
                result(nPoints) = ...
                    (- in(2)           + 8*in(1) ...
                     - 8*in(nPoints-1) + in(nPoints-2))*1/(12*dx);
                result(nPoints-1) = ...
                    (- in(1)           + 8*in(nPoints) ...
                     - 8*in(nPoints-2) + in(nPoints-3))*1/(12*dx);
            
            case 'noBC'
                result(nPoints) = ...
                    (  (137/60)*in(nPoints) - 5*in(nPoints-1) + 5*in(nPoints-2) ...
                     - (10/3)*in(nPoints-3) + (5/4)*in(nPoints-4) - (1/5)*in(nPoints-5))/dx;
        end
    end

    function result = upwindFirstOrder(in)
        % Evaluate the first order derivative according to upwind scheme
        
        % Getting velocity field to determine the direction of scheme
        if (isfield(system.solver.variables, 'velocity'))
            velocity = system.solver.variables.velocity.field.n.X;
        elseif (isfield(system.input.constants.parameters, 'velocity'))
            velocity = system.input.constants.parameters.velocity*ones(nPoints,1);
        else
            error(['Velocity is not a variable, nor defined as a parameter.' ...
                   ' Upwind scheme cannot procede.'])
        end
        
        % Discretization of the first order derivative
        result = zeros(nPoints, 1);
        result(2:nPoints-1) = ...
            (velocity(2:nPoints-1) >= 0).*(in(2:nPoints-1) - in(1:nPoints-2))*1/dx ...
          + (velocity(2:nPoints-1) <  0).*(in(3:nPoints) - in(2:nPoints-1))*1/dx;
        
        % BC correction
        display1DWarnings(system, 'BC')
        switch system.solver.variables.(varName).boundaries.bottom.type
            case 'periodic'
                result(1) = ...
                    (velocity(1) >= 0)*(in(1) - in(nPoints))*1/dx ...
                  + (velocity(1) <  0)*(in(2) - in(1))*1/dx;
                
            case 'noBC'
                result(1) = (-(3/2)*in(1) + 2*in(2) - (1/2)*in(3))*1/dx;
        end

        switch system.solver.variables.(varName).boundaries.top.type
            case 'periodic'
                result(nPoints) = ...
                    (velocity(1) >= 0)*(in(nPoints) - in(nPoints-1))*1/dx ...
                  + (velocity(1) <  0)*(in(1) - in(nPoints))*1/dx;
            
            case 'noBC'
                result(nPoints) = ((3/2)*in(nPoints) - 2*in(nPoints-1) ...
                                 + (1/2)*in(nPoints-2))*1/dx;
        end
    end

    function result = secondOrderCentered(in)
        % Evaluate the second order derivative according to centered scheme
        
        % Discretization of the second order derivative
        result = zeros(nPoints, 1);
        result(2:nPoints-1) = (in(3:nPoints) - 2*in(2:nPoints-1) + in(1:nPoints-2))*1/(dx^2);
        
        % BC correction
        display1DWarnings(system, 'BC')
        switch system.solver.variables.(varName).boundaries.bottom.type
            case 'periodic'
                result(1) = (in(2) - 2*in(1) + in(nPoints))*1/(dx^2);
                
            case 'noBC'
                result(1) = (2*in(1) - 5*in(2) + 4*in(3) - in(4))*1/(dx^2);
        end

        switch system.solver.variables.(varName).boundaries.top.type
            case 'periodic'
                result(nPoints) = (in(1) - 2*in(nPoints) + in(nPoints - 1))*1/(dx^2);
            
            case 'noBC'
                result(nPoints) = (2*in(nPoints) - 5*in(nPoints-1) ...
                                 + 4*in(nPoints-2) - in(nPoints-3))*1/(dx^2);
        end
    end

    function result = Y0(density)
        % Return the correlation function Y0
        
        eta = (pi*system.input.constants.parameters.partDiam^3*density) ...
             /(6*system.input.constants.parameters.partMass);
        
        result = (1/2)*(2 - eta)./(1 - eta).^3;
    end
end

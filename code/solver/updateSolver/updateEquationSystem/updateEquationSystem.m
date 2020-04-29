function system = updateEquationSystem(system)
    % Update the system of equation based on spatial schemes and BCs

    controlInfo = system.input.control.info;
    
    % Generate the system of equation, according to spatial schemes
    
    % --- Add a condition if("A = const"), keep A, else update(A) ---
    switch controlInfo.solver
        case '1stOrder1D'
            system = update1stOrder1DEquationSystem(system);
            
        case '1stOrder'
            system = update1stOrderEquationSystem(system);
        
        otherwise
            warning('Unknown type of solver. Check control file')
            system.error.message = 'Unknown type of solver';
            return
    end
    
    % Correct according to BCs
    system = correctEquationSystemBC(system);
end

% ----- Local function generate1stOrderEquationSystem -----
function system = update1stOrder1DEquationSystem(system)
    % Generate the system of equations, based on schemes and BCs, for the
    % 1st order 1D solver
    
    % Want to solve system Hx = b, create here H (depend on spatial schemes
    % and BC -> constant through time)

    % Update solution variable system of equations
    variables = system.solver.variables;
    solVariable = system.solver.equations.solutionVariable;
    
    for jSV = 1:numel(solVariable.variables)
        switch solVariable.variables{jSV}
            case 'density'
                A.(solVariable.variables{jSV}) = ...
                    -ddxMat(system, variables.velocity.field.n.X);

            case 'velocity'
%                     A.(solVariable.variables{iSV}) = ...


            case 'energy'
%                     A.(solVariable.variables{iSV}) = ...


            otherwise
                system.error.message = 'Unknown type of variable ';
                error(['Unknown type of variable ' solVariable.variables{jSV}])
        end
    end
    
    % Store solution variable system of equations back into system
    system.solver.equations.solutionVariable = solVariable;
end

% ----- Local function generate1stOrderEquationSystem -----
function system = update1stOrderEquationSystem(system)
    % Generate the system of equations, based on schemes and BCs, for the
    % 1st order solver
    
end

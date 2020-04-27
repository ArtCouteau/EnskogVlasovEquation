function system = generateSolverEquationSystem(system)
    % Generate the system of equations, based on schemes and BCs

    controlInfo = system.input.control.info;
    
    switch controlInfo.solver
        case '1stOrder'
            system = generate1stOrderEquationSystem(system);
        
        otherwise
            warning('Unknown type of solver. Check control file')
            system.error.message = 'Unknown type of solver';
            return
    end
end

% ----- Local function generate1stOrderEquationSystem -----
function system = generate1stOrderEquationSystem(system)
    % Generate the system of equations, based on schemes and BCs, for the
    % 1st order solver
    
    % Want to solve system Hx = b, create here H (depend on spatial schemes
    % and BC -> constant through time)

    % Generate solution variable system of equations
    solVariable = system.solver.equations.solutionVariable;
    
    for iSV = 1:numel(solVariable.variables)
        switch solVariable.variables{iSV}
            case 'density'
                
            case 'velocity'
                
            case 'energy'
                
            otherwise
                system.error.message = 'Unknown type of variable ';
                error(['Unknown type of variable ' solVariable.variables{iSV}])
        end
    end
    % Generate stress tensor system of equations
    
    % Generate heat flux system of equations
end

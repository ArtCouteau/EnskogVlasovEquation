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

% ----- Local function update1stOrderEquationSystem -----
function system = update1stOrder1DEquationSystem(system)
    % Update the system of equations, based on schemes and BCs, for the
    % 1st order solver
    
end

% ----- Local function update1stOrderEquationSystem -----
function system = update1stOrderEquationSystem(system)
    % Update the system of equations, based on schemes and BCs, for the
    % 1st order solver
    
end

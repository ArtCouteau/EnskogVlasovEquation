function system = solve(system)
    % Main solver function
    % Run the simulation depending on the selected solver
    
    control = system.input.control;
    
    % Solver selection
    switch control.info.solver
        case '1stOrder'
%             system = solveFirstOrder(system);
        
        otherwise
            warning('Unknown type of solver. Check control file')
            system.error.message = 'Unknown type of solver';
            return
    end
end

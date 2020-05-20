function out = firstOrderCentered(system, in)
    % Return the discretized first order derivative of vector in using
    % centered scheme:
    
    dx = system.solver.mesh.deltaX;
    nPoints = numel(in);
    
    % Discretization of the second order derivative
    out = (in(3:nPoints) - in(1:nPoints-2))*1/(2*dx);
    
    % BC correction
    switch system.input.control.info.schemes.spatial.secondOrder
        case 'periodic'
            out(1) = (in(2) - in(nPoints))*1/(2*dx);
            out(nPoints) = (in(1) - in(nPoints-1))*1/(2*dx);
            
        case 'noBC'
            % 2nd convergence order uncentered schemes
            out(1) = (-(3/2)*in(1) + 2*in(2) - (1/2)*in(3))*1/dx;
            out(nPoints) = ((3/2)*in(nPoints) - 2*in(nPoints - 1) - ...
                (1/2)*in(nPoints - 2))*1/dx;
            
        case 'noJump'
            
        case 'fixedValue'
            
        otherwise
            error(['Unknown boundary condition ' ...
                system.input.control.info.schemes.spatial.secondOrder ...
                ' for first order centered scheme'])
    end
end

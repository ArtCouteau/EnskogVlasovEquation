function out = secondOrderCentered(system, in)
    % Return the discretized second order derivative of vector in using
    % centered scheme:
    
    dx = system.solver.mesh.deltaX;
    nPoints = numel(in);
    
    % Discretization of the second order derivative
    out(2:nPoints-1) = (in(3:nPoints) - 2*in(2:nPoints-1) + in(1:nPoints-2))*1/(dx^2);
    
    out(1) = in(1) - 2;
    out(nPoints) = in(nPoints) - 0;
    
    % BC correction
%     switch system.input.control.info.schemes.spatial.secondOrder
%         case 'periodic'
%             out(1) = (in(2) - 2*in(1) + in(nPoints))*1/(dx^2);
%             out(nPoints) = (in(1) - 2*in(nPoints) + in(nPoints - 1))*1/(dx^2);
%             
%         case 'noBC'
%             % 2nd convergence order uncentered schemes
%             out(1) = (2*in(1) - 5*in(2) + 4*in(3) - in(4))*1/(dx^2);
%             out(nPoints) = (2*in(nPoints) - 5*in(nPoints - 1) + ...
%                 4*in(nPoints - 2) - in(nPoints - 3))*1/(dx^2);
%             
%         case 'noJump'
%             
%         case 'fixedValue'
%             
%         otherwise
%             error(['Unknown boundary condition "' ...
%                 system.input.control.info.schemes.spatial.secondOrder ...
%                 '" for second order centered scheme'])
%     end
end

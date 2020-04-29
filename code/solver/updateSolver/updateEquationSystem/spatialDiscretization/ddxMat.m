function A = ddxMat(system, varargin)
    % Generate discretized matrix for first-order spatial derivative,
    % depending on chosen scheme
    %
    % Discretize: d(parameter*variable)/dx
    
    switch system.input.control.info.schemes.spatial.firstOdrer
        case 'upwind'
            if(nargin == 0)
                error('Extra argument missing to determine side of upwind scheme')
            else
                A = ddxMatUpwind(varargin{1});
            end
            
        otherwise
            error(['Unknown spatial scheme ' scheme])
    end
end

% ----- Local function gradUpwind -----
function A = ddxMatUpwind(parameter)
    % Generate discretized matrix for first-order spatial derivative, when
    % the chosen scheme is upwind
    
    A = spdiags([-(parameter >= 0) (parameter >= 0) 0], -1:1, size(parameter,1), size(parameter,1)) ...
      + spdiags([0 -(parameter < 0) -(parameter >= 0)], -1:1, size(parameter,1), size(parameter,1));
end

function display1DWarnings(system, varargin)
     % Display warnings that some parts of the solver are limited to 1D for
     % now if selected
     
    if (system.input.control.info.display.display1DWarnings)
        disp(['1D warning: ' varargin{1}])
    end
end

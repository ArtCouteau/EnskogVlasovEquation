function display1DWarnings(system, message)
     % Display warnings that some parts of the solver are limited to 1D for
     % now if selected
     
    if (system.input.control.info.display.display1DWarnings)
        disp(message)
    end
end

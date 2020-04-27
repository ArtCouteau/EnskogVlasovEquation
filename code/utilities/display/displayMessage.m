function displayMessage(system, message)
    % Displays message if user has selected displayMessage
    
    if (system.input.control.info.display.displayMessages)
        disp(message)
    end
end

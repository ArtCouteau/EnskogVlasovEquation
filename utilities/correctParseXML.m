function struct = correctParseXML(struct)
    % Removes empty lines created by parseXML when reading input file
    
    struct.Children(1:2:length(struct.Children)) = [];
end

function condition = transformCondition(condition)
    % Convert condition string to node coordinates
    
    % Replace unrecognized characters
    condition = strrep(condition, 'SOE' ,'<=');
    condition = strrep(condition, 'GOE' ,'>=');
    condition = strrep(condition, 'E' ,'=');
    condition = strrep(condition, 'S' ,'<');
    condition = strrep(condition, 'G' ,'>');
    condition = strrep(condition, 'AND' ,'&');
    condition = strrep(condition, 'OR' ,'|');
end

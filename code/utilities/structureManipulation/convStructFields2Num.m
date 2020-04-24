function struct = convStructFields2Num(struct, fields)
    % Converts struct.fields from strings to double
    
    for i = 1:numel(fields)
        struct.(fields{i}) = str2double(struct.(fields{i}));
    end
end

function struct = convStructChildrenFields2Num(struct)
    % Converts ALL struct fields and substructures fields from strings to double
    
    if (ischar(struct))
        struct = str2double(struct);
    else
        fieldNames = fieldnames(struct);
        for i = 1:numel(fieldNames)
            if (isstruct(struct.(fieldNames{i})))
                struct.(fieldNames{i}) = convStructChildrenFields2Num(struct.(fieldNames{i}));
            else
                struct.(fieldNames{i}) = str2double(struct.(fieldNames{i}));
            end
        end
    end
end

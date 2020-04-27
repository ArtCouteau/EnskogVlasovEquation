function struct = convStructFields2Num(struct, fields)
    % Converts struct fields from strings to double. If field is a
    % substruct, converts ALL subfields to double (useful for scalar/vector
    % different structures)

    if (ischar(struct) && ismember(struct, fields))
        struct = str2double(struct);
    elseif(isstruct(struct))
        fieldNames = fieldnames(struct);
        for i = 1:numel(fieldNames)
            if (ismember(fieldNames{i}, fields))
                if (isstruct(struct.(fieldNames{i})))
                    fieldNamesI = fieldnames(struct.(fieldNames{i}));
                    for j = 1:numel(fieldNamesI)
                        struct.(fieldNames{i}).(fieldNamesI{j}) = ...
                            str2double(struct.(fieldNames{i}).(fieldNamesI{j}));
                    end
                elseif (ischar(struct.(fieldNames{i})))
                    struct.(fieldNames{i}) = str2double(struct.(fieldNames{i}));
                end
            end
        end
    end
end

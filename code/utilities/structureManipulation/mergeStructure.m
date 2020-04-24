function struct = mergeStructure(structA, structB)
    % Merge the fields of 2 structures

    if isempty(structA)
        struct=structB;
        return
    elseif isempty(structB)
        struct=structA;
        return
    else
        fieldNamesB = fieldnames(structB);
        struct = structA;
        for j = 1:length(fieldNamesB)
            % Avoid erasing existing field
            if (isfield(struct,fieldNamesB{j}))
                    error(['It is not allowed to merge structures containing ' ...
                          'fields with the same name.'])
            end
            struct.(fieldNamesB{j}) = structB.(fieldNamesB{j});
        end
    end
end

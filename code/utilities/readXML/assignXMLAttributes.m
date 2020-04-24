function XMLFileStruct = assignXMLAttributes(XMLParsedStruct)
    % Read Attributes from XML object and assign it to a structure
    
    for i = 1:length(XMLParsedStruct.Children)
        if(~(strcmp(XMLParsedStruct.Children(i).Name, '#text')))
            % Assign the attributes to the struct
            if(~(isempty(XMLParsedStruct.Children(i).Attributes)))
                for j = 1:length(XMLParsedStruct.Children(i).Attributes)
                    XMLFileStruct.(XMLParsedStruct.Children(i).Attributes(j).Name) = ...
                        XMLParsedStruct.Children(i).Attributes(j).Value;
                end
            end
            % Recursive if nested children
            if(~(isempty(XMLParsedStruct.Children(i).Children)))
                XMLFileStruct.(XMLParsedStruct.Children(i).Name) = ...
                    assignXMLAttributes(XMLParsedStruct.Children(i));
            end
        end
    end
end

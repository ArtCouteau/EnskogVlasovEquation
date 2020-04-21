function XMLFileStruct = readXMLFile(fileName)
    % Read xml file
    
    % Remove unecessary empty lines
    XMLParsedFile = correctParseXML(parseXML(fileName));
    
    % Create structure from name and value, such that XMLFileStruct.name 
    % is a structure containing its value as a string.
    % Ex: XMLFileStruct.tEnd.value = '10' (when reading control file)
    for i = 1:length(XMLParsedFile.Children)
        XMLFileStruct.(XMLParsedFile.Children(i).Attributes(1).Value).value ...
            = XMLParsedFile.Children(i).Attributes(2).Value;
    end
end

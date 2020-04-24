function XMLFileStruct = readXMLFile(struct, fileName)
    % Reads XML user input file
    
    XMLFileStruct = mergeStructure(struct, ...
        assignXMLAttributes(parseXML(fileName)));
end

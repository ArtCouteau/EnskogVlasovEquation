function system = readGeometry(system)
    % Reads user info for geometry
    %     - dimensions: number of dimensions of the simulation
    %     - LX: length of domain in x-direction [m]
    %     - LY: length of domain in x-direction [m]
    %     - LZ: length of domain in x-direction [m]
    %     - nCellsX: number of cells in x-direction
    %     - nCellsY: number of cells in y-direction
    %     - nCellsZ: number of cells in z-direction
    
    % Read XML input file
    geometry = readXMLFile([system.mainPath '\system\geometry.xml']);
    
    % Convert strings to other types (if necessary)
    geometry.dimensions.value = str2double(geometry.dimensions.value);
    geometry.LX.value = str2double(geometry.LX.value);
    geometry.LY.value = str2double(geometry.LY.value);
    geometry.LZ.value = str2double(geometry.LZ.value);
    geometry.nCellsX.value = str2double(geometry.nCellsX.value);
    geometry.nCellsY.value = str2double(geometry.nCellsY.value);
    geometry.nCellsZ.value = str2double(geometry.nCellsZ.value);
    
    % Store geometry information in system structure
    system.input.geometry = geometry;
end

function system = readGeometry(system)
    % Reads user info for geometry
    %     - dimensions: number of dimensions of the simulation
    %     - LX: length of domain in x-direction [m]
    %     - LY: length of domain in x-direction [m]
    %     - LZ: length of domain in x-direction [m]
    %     - nPointsX: number of cells in x-direction
    %     - nPointsY: number of cells in y-direction
    %     - nPointsZ: number of cells in z-direction
    
    % Read XML geometry file
    geometry = [];
    geometry = readXMLFile(geometry, [system.mainPath '\system\geometry.xml']);
    
    % Convert strings to other types (if necessary)
    geometry.info = convStructFields2Num(geometry.info, ...
        {'dimensions','LX','LY','LZ','nPointsX','nPointsY','nPointsZ'});
    
    geometry.info.nPoints = geometry.info.nPointsX*geometry.info.nPointsY*geometry.info.nPointsZ;
    
    % Store geometry information in system structure
    system.input.geometry = geometry;
end

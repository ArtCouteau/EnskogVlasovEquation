function system = generateGrid(system)
    % Uses info from geometry input file to generate the mesh and create
    % the system.mesh structure
    
    geometry = system.input.geometry;
    
    % Creates vectors containing grid points
    system.mesh.X = linspace(0, geometry.LX, geometry.nCellsX + 1);
    system.mesh.Y = linspace(0, geometry.LY, geometry.nCellsY + 1);
    system.mesh.Z = linspace(0, geometry.LZ, geometry.nCellsZ + 1);
    
    % Grid spacing
    system.mesh.deltaX = geometry.LX/geometry.nCellsX;
    system.mesh.deltaY = geometry.LY/geometry.nCellsY;
    system.mesh.deltaZ = geometry.LZ/geometry.nCellsZ;
end

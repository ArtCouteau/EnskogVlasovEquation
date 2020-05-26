function system = generateGrid(system)
    % Uses info from geometry input file to generate the mesh and create
    % the system.mesh structure
    
    geometryInfo = system.input.geometry.info;
    
    % Creates vectors containing grid points
    system.solver.mesh.x = linspace(0, geometryInfo.LX, geometryInfo.nPointsX);
    system.solver.mesh.y = linspace(0, geometryInfo.LY, geometryInfo.nPointsY);
    system.solver.mesh.z = linspace(0, geometryInfo.LZ, geometryInfo.nPointsZ);
    
    % Grid spacing
    system.solver.mesh.deltaX = geometryInfo.LX/geometryInfo.nPointsX;
    system.solver.mesh.deltaY = geometryInfo.LY/geometryInfo.nPointsY;
    system.solver.mesh.deltaZ = geometryInfo.LZ/geometryInfo.nPointsZ;
end

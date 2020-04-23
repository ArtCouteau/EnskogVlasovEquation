function system = generateGrid(system)
    % Uses info from geometry input file to generate the mesh and create
    % the system.mesh structure
    
    geometryInfo = system.input.geometry.info;
    solverInfo = system.solver.info;
    
    % Creates vectors containing grid points
    system.solver.mesh.X = linspace(0, geometryInfo.LX, geometryInfo.nCellsX)';
    system.solver.mesh.Y = linspace(0, geometryInfo.LY, geometryInfo.nCellsY)';
    system.solver.mesh.Z = linspace(0, geometryInfo.LZ, geometryInfo.nCellsZ)';
    
    % Grid spacing
    system.solver.mesh.deltaX = geometryInfo.LX/geometryInfo.nCellsX;
    system.solver.mesh.deltaY = geometryInfo.LY/geometryInfo.nCellsY;
    system.solver.mesh.deltaZ = geometryInfo.LZ/geometryInfo.nCellsZ;
    
    % Matrices containing solution variables (Euler explicit)
    for i = 1:solverInfo.nVariables
        system.solver.variables.(solverInfo.variables{i}).actual = ...
            zeros(geometryInfo.nCellsX, geometryInfo.nCellsY, geometryInfo.nCellsZ);
        system.solver.variables.(solverInfo.variables{i}).old = ...
            system.solver.variables.(solverInfo.variables{i}).actual;
    end
end

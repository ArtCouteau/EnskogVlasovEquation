function struct = convDomain2Coordinates(struct, mesh)
    % Convert domain to node coordinates
    
    struct.type.domain.physical = struct.type.domain;
    struct.type.domain = rmfield(struct.type.domain,{'X0','X1','Y0','Y1','Z0','Z1'});
    for iDir = ['X','Y','Z']
        for j01 = ['0','1']
            struct.type.domain.nodes.([iDir j01]) = ...
                (struct.type.domain.physical.([iDir j01]) == 0)*1 + ... % Matlab starts ind at 1
                floor(struct.type.domain.physical.([iDir j01])/mesh.(['delta' iDir]));
        end
    end
end

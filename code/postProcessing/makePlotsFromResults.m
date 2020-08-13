function makePlotsFromResults(system)
    % Create a video from simulation results, stored in output/<simName> folder
    
    geometryInfo = system.input.geometry.info;
    folderID = ['system\output\' system.input.control.info.outputName];
    
    if (numel(dir(folderID)) == 2)
        disp(['No output files were created during the simulation,' ...
              'bypassing video creation'])
    else
        % Video options
        video = VideoWriter(['system\output\' system.input.control.info.outputName ...
                             '\' system.input.control.info.outputName]);
        video.FrameRate = ceil(system.solver.timeControl.nIter/system.input.control.info.outputFreq/10);
        open(video);
        
        % Figure options
        hFigure = figure('visible','off');
        set(hFigure, 'Units', 'Normalized', 'OuterPosition', [0, 0.25, 1, 0.75]);
        
        % Results
        outputDir = dir(folderID);
        outputDir(1:2) = []; % Remove . and ..
        
        % Sort the directories by time stamp
        outputDirName = []; rmOutputDir = [];
        for iT = 1:numel(outputDir)
            if (outputDir(iT).isdir)
                outputDirName = [outputDirName; str2double(outputDir(iT).name)];
            else
                rmOutputDir = [rmOutputDir iT];
            end
        end
        outputDir(rmOutputDir) = [];
        outputDirNameSorted = sort(outputDirName);
        
        for iT = 1:numel(outputDirName)
            iTN = find(outputDirName == outputDirNameSorted(iT), 1);
            outputDirTime = dir([folderID '\' outputDir(iTN).name]);
            outputDirTime(1:2) = []; % Remove . and ..
            for jV = 1:numel(outputDirTime)
                subplot(1,system.solver.info.nVariables,jV)
                fileID = fopen([folderID '\' outputDir(iTN).name '\' outputDirTime(jV).name],'r');
                plot(linspace(0,geometryInfo.LX,geometryInfo.nPoints)', ...
                     fscanf(fileID,'%f'))
                fclose(fileID);
                title(system.solver.variables.(erase(outputDirTime(jV).name,'.txt')).name)
            end
            
            % Add frame to video
            sgtitle(['Time t = ' num2str(outputDir(iTN).name)])
            writeVideo(video, getframe(hFigure));

            % Save figure
            if (system.input.control.info.postProcessing.plots)
                saveas(hFigure, [folderID '\' outputDir(iTN).name '\variables.png'])
            end
        end

        close(video);
    end

end

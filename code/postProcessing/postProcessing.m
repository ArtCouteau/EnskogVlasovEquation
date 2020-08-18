function postProcessing(system)
    % Use results from simulation to make plots, videos, ...
   
    postProcessing = system.input.control.info.postProcessing;
    
    % Make plots and video
    if (postProcessing.plots)
        disp('Creating plots from output ...')
        makePlotsFromResults(system);
        disp('Plots created')
    end
    
    % Copy the control and geometry files
%     copyfile([system.mainPath '\system\control.xml'], [system.mainPath '\output\control.xml'])
%     copyfile([system.mainPath '\system\geometry.xml'], [system.mainPath '\output\geometry.xml'])
end
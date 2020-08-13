% This is the main file of the project affiliated to the master thesis:
% "A continuous model for liquid-vapor transport processes based on 
% Enskog-Vlasov equation: Simulation and Analysis"
% 
% Author: Arthur Couteau
% Supervisor: Dr-Ing. Henning Struchtrup

clearvars
close all

disp('Starting solver ...')

% Include path to all functions
system.mainPath = pwd;
addpath(genpath(system.mainPath))

% Initialize simulation
disp('Initializing simulation ...')
system = initialize(system);
disp('Initialization finished')

% Starting solver
disp('Running simulation ...')
system = solve(system);
disp('Simulation finished')

% Post-processing
disp('Starting post-processing ...')
postProcessing(system);
disp('Post-processing finished')

% Remove path to all functions
rmpath(genpath(system.mainPath))

disp('Solver finished running')

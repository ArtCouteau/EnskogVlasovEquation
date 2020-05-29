% This is the main file of the project affiliated to the master thesis:
% "A continuous model for liquid-vapor transport processes based on 
% Enskog-Vlasov equation: Simulation and Analysis"
% 
% Author: Arthur Couteau
% Supervisor: Dr-Ing. Henning Struchtrup

clearvars
close all

% Include path to all functions
system.mainPath = pwd;
addpath(genpath(system.mainPath))

% Initialize simulation
system = initialize(system);

% Starting solver
system = solve(system);

% Remove path to all functions
rmpath(genpath(system.mainPath))

disp('Simulation has ended')

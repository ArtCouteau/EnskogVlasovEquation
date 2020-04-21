% This is the main file of the project affiliated to the master thesis:
% "A continuous model for liquid-vapor transport processes based on 
% Enskog-Vlasov equation: Simulation and Analysis"
% 
% Author: Arthur Couteau
% Supervisor: Dr-Ing. Henning Struchtrup

clearvars
close all

% Include path for all functions
system.mainPath = pwd;
addpath(genpath(system.mainPath))

% Reading control input file
system = readInput(system);

% Starting solver
% system = solve(system);

% Remove path
rmpath(genpath(system.mainPath))

% Main script for MATLAB Animated Demo
% This demonstrates MATLAB's animation and physics simulation capabilities

clear; clc; close all;

fprintf('MATLAB Animated Physics Demo\n');
fprintf('============================\n\n');

% Demo parameters
fprintf('Setting up bouncing ball simulation...\n');
num_balls = 3;
simulation_time = 10; % seconds
fps = 30;

% Initialize the physics simulation
[balls, room] = setup_physics_world(num_balls);

fprintf('Physics world created with %d balls\n', num_balls);
fprintf('Room dimensions: %.1f x %.1f units\n', room.width, room.height);

% Run the animated simulation
fprintf('\nStarting animation (%.1f seconds at %d FPS)...\n', simulation_time, fps);
fprintf('Press Ctrl+C to stop early, or wait for completion.\n\n');

final_stats = animate_bouncing_balls(balls, room, simulation_time, fps);

% Display results
fprintf('\nAnimation completed!\n');
fprintf('====================\n');
display_simulation_stats(final_stats);

fprintf('\nDemo completed successfully!\n');
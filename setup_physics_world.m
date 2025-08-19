function [balls, room] = setup_physics_world(num_balls)
% SETUP_PHYSICS_WORLD Initialize a physics simulation with bouncing balls
%
% Inputs:
%   num_balls - Number of balls to create
%
% Outputs:
%   balls - Struct array containing ball properties
%   room  - Struct containing room boundaries
%
% This function demonstrates MATLAB's struct handling and random number generation

    % Room setup
    room.width = 10;
    room.height = 8;
    room.gravity = -9.81; % m/s^2
    room.damping = 0.85;  % Energy loss on bounce (0-1)
    
    % Initialize balls with random properties
    balls = struct();
    colors = ['r', 'g', 'b', 'm', 'c', 'y'];
    
    for i = 1:num_balls
        % Random starting position (avoid edges)
        balls(i).x = 1 + rand() * (room.width - 2);
        balls(i).y = 2 + rand() * (room.height - 3);
        
        % Random starting velocity
        balls(i).vx = (rand() - 0.5) * 6; % -3 to 3 m/s
        balls(i).vy = rand() * 3 + 1;     % 1 to 4 m/s (upward)
        
        % Random ball properties
        balls(i).radius = 0.2 + rand() * 0.3; % 0.2 to 0.5
        balls(i).mass = balls(i).radius^2;    % Area-based mass
        balls(i).color = colors(mod(i-1, length(colors)) + 1);
        
        % Tracking
        balls(i).bounce_count = 0;
        balls(i).max_height = balls(i).y;
        balls(i).distance_traveled = 0;
    end
    
    fprintf('  Ball properties generated:\n');
    for i = 1:num_balls
        fprintf('    Ball %d: pos(%.1f,%.1f), vel(%.1f,%.1f), r=%.2f, color=%s\n', ...
            i, balls(i).x, balls(i).y, balls(i).vx, balls(i).vy, ...
            balls(i).radius, balls(i).color);
    end
end

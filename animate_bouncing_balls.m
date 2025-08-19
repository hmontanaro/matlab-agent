function final_stats = animate_bouncing_balls(balls, room, sim_time, fps)
% ANIMATE_BOUNCING_BALLS Run real-time physics simulation with animation
%
% Inputs:
%   balls    - Array of ball structs with position, velocity, properties
%   room     - Room struct with boundaries and physics constants
%   sim_time - Total simulation time in seconds
%   fps      - Frames per second for animation
%
% Outputs:
%   final_stats - Struct with simulation statistics
%
% This function demonstrates MATLAB's real-time plotting, animation,
% physics calculations, and interactive graphics

    dt = 1/fps;           % Time step
    total_frames = sim_time * fps;
    
    % Setup figure and animation
    fig = figure('Name', 'Bouncing Balls Physics Demo', 'Position', [100, 100, 800, 600]);
    ax = axes('XLim', [0, room.width], 'YLim', [0, room.height]);
    axis equal;
    grid on;
    hold on;
    
    % Configure axes properties
    set(ax, 'Color', [0.95, 0.95, 0.95]); % Light gray background
    set(fig, 'Color', 'white');
    
    % Visual elements
    title('Bouncing Balls - Real-time Physics Simulation', 'FontSize', 14);
    xlabel('X Position (meters)');
    ylabel('Y Position (meters)');
    
    % Room boundaries
    rectangle('Position', [0, 0, room.width, room.height], ...
              'EdgeColor', 'k', 'LineWidth', 2);
    
    % Initialize ball graphics
    num_balls = length(balls);
    ball_handles = gobjects(num_balls, 1);
    trail_handles = gobjects(num_balls, 1);
    
    for i = 1:num_balls
        % Create ball circle
        ball_handles(i) = viscircles([balls(i).x, balls(i).y], balls(i).radius, ...
                                   'Color', balls(i).color, 'LineWidth', 2);
        
        % Initialize trail tracking
        balls(i).trail_x = balls(i).x;
        balls(i).trail_y = balls(i).y;
    end
    
    % Stats tracking
    start_time = tic;
    frame_times = zeros(total_frames, 1);
    
    % Animation loop
    for frame = 1:total_frames
        frame_start = tic;
        
        % Update physics for each ball
        for i = 1:num_balls
            % Store old position for distance calculation
            old_x = balls(i).x;
            old_y = balls(i).y;
            
            % Apply gravity
            balls(i).vy = balls(i).vy + room.gravity * dt;
            
            % Update position
            balls(i).x = balls(i).x + balls(i).vx * dt;
            balls(i).y = balls(i).y + balls(i).vy * dt;
            
            % Calculate distance traveled
            dx = balls(i).x - old_x;
            dy = balls(i).y - old_y;
            balls(i).distance_traveled = balls(i).distance_traveled + sqrt(dx^2 + dy^2);
            
            % Update max height
            if balls(i).y > balls(i).max_height
                balls(i).max_height = balls(i).y;
            end
            
            % Collision detection and response
            
            % Floor collision
            if balls(i).y - balls(i).radius <= 0
                balls(i).y = balls(i).radius;
                balls(i).vy = -balls(i).vy * room.damping;
                balls(i).bounce_count = balls(i).bounce_count + 1;
            end
            
            % Ceiling collision
            if balls(i).y + balls(i).radius >= room.height
                balls(i).y = room.height - balls(i).radius;
                balls(i).vy = -balls(i).vy * room.damping;
                balls(i).bounce_count = balls(i).bounce_count + 1;
            end
            
            % Left wall collision
            if balls(i).x - balls(i).radius <= 0
                balls(i).x = balls(i).radius;
                balls(i).vx = -balls(i).vx * room.damping;
                balls(i).bounce_count = balls(i).bounce_count + 1;
            end
            
            % Right wall collision
            if balls(i).x + balls(i).radius >= room.width
                balls(i).x = room.width - balls(i).radius;
                balls(i).vx = -balls(i).vx * room.damping;
                balls(i).bounce_count = balls(i).bounce_count + 1;
            end
        end
        
        % Update graphics
        for i = 1:num_balls
            % Delete old circle
            delete(ball_handles(i));
            
            % Draw new circle
            ball_handles(i) = viscircles([balls(i).x, balls(i).y], balls(i).radius, ...
                                       'Color', balls(i).color, 'LineWidth', 2);
            
            % Update trail (keep last 50 points)
            balls(i).trail_x(end+1) = balls(i).x;
            balls(i).trail_y(end+1) = balls(i).y;
            if length(balls(i).trail_x) > 50
                balls(i).trail_x(1) = [];
                balls(i).trail_y(1) = [];
            end
            
            % Draw trail
            if ishandle(trail_handles(i))
                delete(trail_handles(i));
            end
            if length(balls(i).trail_x) > 1
                trail_handles(i) = plot(balls(i).trail_x, balls(i).trail_y, ...
                                      balls(i).color, 'LineWidth', 1, 'LineStyle', ':');
            end
        end
        
        % Update title with frame info
        elapsed_time = frame * dt;
        title(sprintf('Bouncing Balls - Time: %.1fs (Frame %d/%d)', ...
              elapsed_time, frame, total_frames), 'FontSize', 14);
        
        % Force graphics update
        drawnow;
        
        % Maintain framerate
        frame_times(frame) = toc(frame_start);
        target_time = 1/fps;
        actual_time = frame_times(frame);
        if actual_time < target_time
            pause(target_time - actual_time);
        end
        
        % Progress indicator every second
        if mod(frame, fps) == 0
            fprintf('  Time: %.1fs, Avg FPS: %.1f\n', elapsed_time, 1/mean(frame_times(max(1,frame-fps):frame)));
        end
    end
    
    total_time = toc(start_time);
    avg_fps = total_frames / total_time;
    
    % Compile final statistics
    final_stats.simulation_time = sim_time;
    final_stats.actual_time = total_time;
    final_stats.target_fps = fps;
    final_stats.actual_fps = avg_fps;
    final_stats.total_frames = total_frames;
    final_stats.balls = balls;
    final_stats.room = room;
    
    fprintf('  Animation completed in %.2f seconds (target: %.1fs)\n', total_time, sim_time);
    fprintf('  Average FPS: %.1f (target: %d)\n', avg_fps, fps);
end

function display_simulation_stats(stats)
% DISPLAY_SIMULATION_STATS Show comprehensive simulation results
%
% Input:
%   stats - Struct containing simulation statistics and ball data
%
% This function demonstrates MATLAB's formatted output, data analysis,
% and statistical calculations

    fprintf('TIMING PERFORMANCE:\n');
    fprintf('   Target simulation time: %.1f seconds\n', stats.simulation_time);
    fprintf('   Actual execution time:  %.2f seconds\n', stats.actual_time);
    fprintf('   Performance ratio:      %.1f%% of real-time\n', ...
            (stats.simulation_time / stats.actual_time) * 100);
    fprintf('   Target FPS: %d, Actual FPS: %.1f\n\n', ...
            stats.target_fps, stats.actual_fps);
    
    fprintf('BALL STATISTICS:\n');
    fprintf('   %-6s %-12s %-8s %-8s %-10s %-8s\n', ...
            'Ball', 'Final Pos', 'Bounces', 'Max Ht', 'Distance', 'Avg Speed');
    fprintf('   %s\n', repmat('-', 1, 65));
    
    total_bounces = 0;
    total_distance = 0;
    
    for i = 1:length(stats.balls)
        ball = stats.balls(i);
        avg_speed = ball.distance_traveled / stats.simulation_time;
        
        fprintf('   %-6d (%.1f,%.1f)  %-8d %-8.1f %-10.1f %-8.1f\n', ...
                i, ball.x, ball.y, ball.bounce_count, ball.max_height, ...
                ball.distance_traveled, avg_speed);
        
        total_bounces = total_bounces + ball.bounce_count;
        total_distance = total_distance + ball.distance_traveled;
    end
    
    fprintf('   %s\n', repmat('-', 1, 65));
    fprintf('   TOTALS: %d bounces, %.1f units traveled\n\n', ...
            total_bounces, total_distance);
    
    fprintf('PHYSICS WORLD:\n');
    fprintf('   Room size:      %.1f x %.1f units\n', stats.room.width, stats.room.height);
    fprintf('   Gravity:        %.2f m/s²\n', stats.room.gravity);
    fprintf('   Damping factor: %.2f (%.0f%% energy retained)\n', ...
            stats.room.damping, stats.room.damping * 100);
    fprintf('   Total energy:   Decreasing due to damping\n\n');
    
    % Some interesting calculations
    avg_bounces_per_ball = total_bounces / length(stats.balls);
    bounce_rate = total_bounces / stats.simulation_time;
    
    fprintf('DERIVED METRICS:\n');
    fprintf('   Average bounces per ball: %.1f\n', avg_bounces_per_ball);
    fprintf('   Bounce rate:              %.1f bounces/second\n', bounce_rate);
    fprintf('   Average ball speed:       %.2f units/second\n', ...
            total_distance / length(stats.balls) / stats.simulation_time);
    
    % Find the most active ball
    [max_bounces, most_active_idx] = max([stats.balls.bounce_count]);
    [max_distance, most_traveled_idx] = max([stats.balls.distance_traveled]);
    
    fprintf('\nCHAMPIONS:\n');
    fprintf('   Most bounces:     Ball %d (%d bounces)\n', most_active_idx, max_bounces);
    fprintf('   Most distance:    Ball %d (%.1f units)\n', most_traveled_idx, max_distance);
    fprintf('   Highest point:    %.1f units\n', max([stats.balls.max_height]));
end

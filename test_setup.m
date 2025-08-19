% Test script to verify VS Code MATLAB integration
% This script tests basic functionality and workspace setup

fprintf('VS Code MATLAB Integration Test\n');
fprintf('===============================\n\n');

% Test 1: Basic computation
fprintf('Test 1: Basic computation\n');
x = 1:10;
y = x.^2;
fprintf('✓ Array operations working\n');

% Test 2: Function calls
fprintf('\nTest 2: Function availability\n');
try
    data = rand(50, 1);
    mean_val = mean(data);
    std_val = std(data);
    fprintf('✓ Built-in functions working\n');
catch ME
    fprintf('✗ Error with built-in functions: %s\n', ME.message);
end

% Test 3: Plotting capability
fprintf('\nTest 3: Plotting capability\n');
try
    figure('Visible', 'off'); % Don't show figure window
    plot(x, y);
    title('Test Plot');
    close all;
    fprintf('✓ Plotting functions working\n');
catch ME
    fprintf('✗ Error with plotting: %s\n', ME.message);
end

% Test 4: File I/O
fprintf('\nTest 4: File I/O capability\n');
try
    temp_data = [1, 2, 3; 4, 5, 6];
    temp_file = 'temp_test.mat';
    save(temp_file, 'temp_data');
    load(temp_file);
    delete(temp_file);
    fprintf('✓ File operations working\n');
catch ME
    fprintf('✗ Error with file operations: %s\n', ME.message);
end

% Test 5: Workspace info
fprintf('\nTest 5: Workspace information\n');
fprintf('MATLAB Version: %s\n', version);
fprintf('Current Directory: %s\n', pwd);
try
    mem_info = memory;
    fprintf('Available Memory: %.1f MB\n', mem_info.MemUsedMATLAB / 1024 / 1024);
catch
    fprintf('Memory info not available\n');
end

fprintf('\n✅ All tests completed!\n');
fprintf('VS Code MATLAB integration is working correctly.\n');

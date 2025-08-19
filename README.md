# MATLAB Development with VS Code

This project demonstrates MATLAB development with Visual Studio Code integration for compatibility with GitHub Copilot and agents.

The intent of this tool is to show you a VSCode workflow that is compatible with MATLAB. Thus, the included `.m` files are used purely to have a self-contained demo and show compatibility with the different Matlab functions. Integration is achieved entirely via the `.vscode` folder. 

To allow for VSCode integration into an existing MATLAB project then simply copy the `.vscode` folder into your MATLAB project directory and open your project's root directory with VSCode. Make sure to install the recommended extensions. 

## Project Files
- `main.m` - Animated bouncing balls physics simulation
- `test_setup.m` - Setup verification and testing  
- `test_signal_processing.m` - Signal processing demonstration
- `setup_physics_world.m` - Physics simulation initialization
- `animate_bouncing_balls.m` - Real-time animation with physics
- `display_simulation_stats.m` - Results and statistics display

## Quick Start

### Running MATLAB Code
1. **F5** - Run current script (recommended)
2. **Ctrl+Shift+B** - Build and run current script
3. **Ctrl+Shift+P** → "Tasks: Run Task" for more options

### Available Tasks
- **Run MATLAB Script** - Execute the current .m file
- **Check MATLAB Syntax** - Validate code syntax
- **Start MATLAB Interactive Session** - Open MATLAB terminal

### Testing the Setup
1. Open `main.m` (or any `.m` file)
2. Press `F5`
3. Watch the animated bouncing balls simulation
4. Interact with variables in the integrated terminal (**Ctrl+Shift+`**)

## VS Code Configuration

### Required Extensions
- **MATLAB** by MathWorks
- **JSON** by Microsoft (optional)

### MATLAB Path Setup
If using a different MATLAB version, update `.vscode/settings.json`:
```json
"matlab.installPath": "C:\\Program Files\\MATLAB\\R2024a"
```

## Advanced: Terminal Usage

### Quick Commands
```powershell
# Run a script
matlab -batch "main"

# Check syntax
matlab -batch "checkcode('main.m')"

# Interactive session
matlab -nodesktop -nosplash -noFigureWindows
```

### Debugging
1. Set breakpoints by clicking line numbers
2. Use "Start MATLAB Interactive Session" task
3. Use MATLAB debug commands:
   ```matlab
   dbstop if error        % Stop on errors
   dbclear all           % Clear breakpoints
   ```

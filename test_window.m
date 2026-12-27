function test_window
% Run from the repository root. Never close figures that were open before.
oldpath = path;
restore = onCleanup(@() path(oldpath));
addpath(fullfile(fileparts(mfilename('fullpath')), 'gui'));
f = gui_demo_01('off');
cleanup = onCleanup(@() close(f));
assert(strcmp(f.Name,'Welcome to LEAD-DBS'));
assert(strcmp(f.NumberTitle,'off') && strcmp(f.MenuBar,'none') && strcmp(f.ToolBar,'none'));
assert(all(abs(f.Position(3:4)-[900 620])<=20) && all(f.Color==1));
label = findobj(f,'Style','text');
assert(isscalar(label) && strcmp(label.String,'Welcome to Lead-DBS'));
assert(isequal(label.Position,[40 560 320 30]) && label.FontSize==14);
assert(all(label.BackgroundColor==1) && all(abs(label.ForegroundColor-0.45)<1e-6));
label.Position(1)=80;
assert(isequal(label.Position,[80 560 320 30]));
disp('MATLAB GUI OK: 900x620, x=40 -> 80');
end

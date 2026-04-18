function [maxAlt,range,v_impact,t_impact] = cannon_projectile_performance(theta,v_exit,projectile)
A = pi * (projectile.diam/2)^2; % [ft^2] max cross-sectional area of projectile
CD = projectile.CD;
g = 32.174; % [ft/s^2] gravity
m = projectile.W / g;% [slug] mass of projectile
t_max = 30; % [s] maximum time for trajectory
delta_t = 0.1; % [s] time step for numerical integration
t_init = 0; % [s] initial time
x_init = 0; % [ft] initial x-position

theta_deg = [45, 47.90430746, 50.94716284, 54.10951526, 57.05332847, ...
    60.0901601, 63.23669432, 66.27298129, 69.30823602, 72.32860457, ...
    75.37654374, 78.42118828, 81.49857257, 84.49435856, 87.61235248, 90];
yinit_ft = [7.3, 7.605, 7.9075, 8.200833333, 8.455, 8.695833333, 8.924166667, ...
    9.121666667, 9.296666667, 9.4475, 9.576666667, 9.6825, 9.764166667, ...
    9.82, 9.8525, 9.86];

p = polyfit(theta_deg,yinit_ft,2);
y_init = polyval(p,theta);

v_x_init = v_exit * cosd(theta);
v_y_init = v_exit * sind(theta);

[t, x, y, v_x, v_y, v, a_x, a_y] = get_projectile_trajectory(g, m, CD, A, t_max, delta_t, t_init, x_init, y_init, v_x_init, v_y_init);

maxAlt = max(y);
range = x(end) - x(1);
v_impact = v(end);
t_impact = t(end);
end
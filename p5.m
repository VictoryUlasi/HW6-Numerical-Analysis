
range_req = 500;
projectile.W = 2.02;
projectile.CD = 0.30;
projectile.diam = 0.090 * 3.28084;
v_exit_given = 150;
theta_given = 60;

f_V_exit = @(V_exit) solve_for_desired_range(V_exit , theta_given , range_req , projectile);

V_exit = fzero(f_V_exit , 50)

f_theta = @(theta) solve_for_desired_range(v_exit_given , theta , range_req , projectile);

req_launch_angle = fzero(f_theta , 50)
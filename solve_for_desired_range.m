function error =  solve_for_desired_range(v_exit,theta,range_req,projectile)

[maxAlt,range,v_impact,t_impact] = cannon_projectile_performance(theta,v_exit,projectile);
error = range - range_req;

end
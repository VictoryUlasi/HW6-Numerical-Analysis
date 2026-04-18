
W_array     = linspace(1, 5, 50);
theta_array = [45, 50, 55, 60];
range_req   = 500;
projectile.CD   = 0.30;
projectile.diam = 0.090 * 3.28084;

V_exit_matrix = NaN(length(theta_array), length(W_array));

for i = 1:length(theta_array)
    theta = theta_array(i);
    for j = 1:length(W_array)
        projectile.W = W_array(j);
        f = @(V_exit) solve_for_desired_range(V_exit, theta, range_req, projectile);
        V_exit_matrix(i,j) = fzero(f, 50);
    end
end

figure;
hold on;
for i = 1:length(theta_array)
    plot(W_array, V_exit_matrix(i,:), 'LineWidth', 1.5);
end
hold off;
xlabel('Projectile Weight (lb)');
ylabel('Exit Velocity (ft/s)');
title('Required Exit Velocity vs Projectile Weight');
legend('45°','50°','55°','60°', 'Location', 'best');
grid on;
saveas(gcf, 'p5_plot.png');
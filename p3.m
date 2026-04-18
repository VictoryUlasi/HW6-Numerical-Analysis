f = @(t) (t^2 * cos(t)) + (2*t^3) + (t*sin(t)) - (exp(t));
df = @(t) 3*t*cos(t) - t^2 * sin(t) + 6* t^2 + sin(t) - exp(t);
t0 = 2;
tol = 0.0000001;
maxIter = 1000;

root = newton_raphson(f,df,t0,tol,maxIter);

function root = newton_raphson(f, df, x0, tol, maxIter)
    for i = 1:maxIter
        dfx = df(x0);
        if abs(dfx) < eps %eps is 2.2204e-16
            error('Derivative is too close to zero. Newton-Raphson may fail.');
        end

        x1 = x0 - f(x0)/dfx;

        if abs(x1 - x0) < tol || abs(f(x1)) < tol
            root = x1;
            return
        end

        x0 = x1;
    end
end

%plot
fig1 = figure;
fplot(f,'-r','LineWidth',1)
hold on
xline(root,'--k')
xlim([-3,3])
ylim([-3,3])
xline(0,'LineWidth',2);
yline(0,'LineWidth',2);
legend('t^2 * cos(t)) + (2*t^3) + (t*sin(t)) - (exp(t)','root', 'Location','northwest')
grid on;
grid minor;
ylabel('f(t)')
xlabel('t')
saveas(fig1 , 'p3_plot.png');
f = @(z) cos(z) + exp(z) - z^2 - 1;
zL = -1;
zR = 0;
tol = 0.001;
maxIter = 1000;

root = bisection(f,zL,zR,tol,maxIter);

function root = bisection(f, xL, xR, tol, maxIter)
if f(xL)*f(xR) > 0
    error('There is no sign change for the given interval.');
end
for i = 1:maxIter
    xM = (xL + xR)/2;
    if abs(f(xM)) < tol || abs(xR - xL) < tol
    root = xM;
    return
    end

    if f(xL)*f(xM) < 0
    xR = xM;
    else
    xL = xM;
    end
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
legend('cos(z) + exp(z) - z^2 - 1','root', 'Location','best')
grid on;
grid minor;
ylabel('f(z)')
xlabel('z')
saveas(fig1 , 'p1_plot.png');
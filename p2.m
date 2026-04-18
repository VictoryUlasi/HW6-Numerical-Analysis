f = @(z) cos(z) + exp(z) - z^2 - 1;
df = @(z) -sin(z) + exp(z) - 2*z;
z0 = -4;
tol = 0.001;
maxIter = 1000;

root = newton_raphson(f,df,z0,tol,maxIter);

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
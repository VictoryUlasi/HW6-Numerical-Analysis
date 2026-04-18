answers = zeros(8);

%1
f = @(x) x^3 - x - 2;
answers(1) = fzero(f,1.5);
%Root = 1.5214

%2
f = @(x) exp(-x) - x;
answers(2) = fzero(f,0.5);
%Root = 0.5671

%3
f = @(x) cos(x) - x;
answers(3) = fzero(f,0.7);
%Root = 0.7391

%4
f = @(x) log(x) + x - 2;
answers(4) = fzero(f,1.5);
%Root = 1.5571

%5
f = @(x) x^3 - 4*x + 1;
answers(5) = fzero(f,[0,1]);
%Root = 0.2541

%6
f = @(x) sin(x) - 0.5*x;
answers(6) = fzero(f,[1,3]);
%Root = 1.8955

%7
f = @(x) log(x) + 2 - x;
answers(7) = fzero(f,[2,4]);
%Root = 3.1462

%8
f = @(x) tan(x) - x;
answers(8) = fzero(f,[4,4.5]);
%Root = 4.4934  
clear;clc;
m = 31;n = 41;
x = linspace(0,4,n);
y = linspace(0,3,m);
u = ones(m,n);
h = u(1,2)-u(1,1);
u(m,:) = 0;
u(:,n) = 0;
u(1,:) = sin(pi./4.*x);
u(:,1) = y.*(y-3);
f = zeros(m,n);

u = gauss_omega_pde(u,f,h);

[x,y] = meshgrid(x,y);
surf(x,y,u);
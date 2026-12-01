clear;clc;
a = 6;b = 4;
h = 0.1;
x = 0:h:a;
y = (-b/2:h:b/2)';
m = length(y);
n = length(x);
f = -y*x.^2;
u = ones(m,n);
u(m,:) = 0;
u(:,n) = 0;
u(1,:) = 0;
u(:,1) = 0;

u = gauss_omega_pde(u,f,h);

[x,y] = meshgrid(x,y);
surf(x,y,u);
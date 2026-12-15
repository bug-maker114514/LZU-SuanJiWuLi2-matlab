clear;clc;close all;

% 薛定谔方程-phi_xx+Vphi=epsolonphi
% 参数V=0,边界条件phi(0)=phi(1)=0

% 参数
V = 0;
n = 101;
h = 1/(n+1);

% 准备三对角矩阵
d0 = ones(1,n)*(V+2/h^2);
dpm1 = -1/h^2*ones(1,n-1);
H = diag(d0,0)+diag(dpm1,1)+diag(dpm1,-1);

% 找本征值
[lambda,i] = eigenvalue(H);
disp(lambda(1:i));
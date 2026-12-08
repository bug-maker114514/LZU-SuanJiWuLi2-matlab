clear;clc;clear all;

% 解波动方程u_tt=u_xx
% 显然波速c = 1,f = 0
% 初始条件u=sinpix,u_t=x(1-x)
% 边界条件u(0)=u(1)=0

% 参数
h = 0.01,dt = 0,001;c = 1;
P = (dt*c/h)^2% 满足P<1收敛
f = 0;
% 初始条件匿名函数
R1 = @(x) sin(pi*x);
R2 = @(x) x*(1-x);
% 变量x,初始条件两个u
x = 0:h:1;
n = length(x);
u_old = R1(x);
u_new = R1(x)+dt*R2(x);
% 第三类边界条件参数
a1 = 1;a2 = 1;
b1 = 0;b2 = 0;
c1 = 0;c2 = 0;
%

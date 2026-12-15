clear;clc;close all;

% 用隐式法解扩散方程kuosan2
% D=a^2=10,f=0,边界条件u(0)=u(20)=0
% 初始条件u(x)=1,10<=x<=11,其他地方u=0

% 参数，变量，初始条件，边界条件
f = 0; D = 10;
h = 0.1; dt = 0.1;
% 无条件稳定
x = 0:h:20;
n = length(x);
u = zeros(1,n);
u(101:111) = 1;
% 准备好矩阵乘法的三对角矩阵A,b
sigma = D.*dt./h.^2;
d0 = (1+2.*sigma).*ones(1,n);
dpm1 = -sigma.*ones(1,n-1);
A = diag(d0,0)+diag(dpm1,1)+diag(dpm1,-1);
b = u';
% 循环迭代下一时刻
time = 0;
end_time = 25;
loop = 0;
pic = plot(nan,nan,'b-','LineWidth',1.5);
grid on;
xlim([0,20]);
ylim([0,1]);
time_title = title('time = 0.000000');
while time < end_time
    % 循环1次刷新一次图
    if mod(loop,1)==0
        set(pic,'XData',x,'YData',b);
        set(time_title,'String',sprintf('time = %f',time));
        drawnow;
    end
    % 下一时刻,追赶法
    b = triple_chace(A,b);
    pause(10*dt);
    loop = loop + 1;
    time = time + dt;
end


clear;clc;clear all;

% 用六点差分解扩散方程kuosan1
% D=1,f=0,边界条件u(0)=u(1)=0
% 初始条件u(x)=很长式子

% 参数，变量，初始条件，边界条件
f = 0; D = 1;
h = 0.01; dt = 0.0001;
x = 0:h:1;
n = length(x);
u = exp(-20.*(x-1./2).^2)-exp(-20.*(x-3./2).^2)-exp(-20.*(x+1./2).^2);
u(1) = 0;u(n) = 0;
% 准备好矩阵乘法的三对角矩阵A,b
% 第三类边界条件
a1 = 1;a2 = 1;
b1 = 0;b2 = 0;
c1 = 0;c2 = 0;
% P
P = dt*D/h^2;
P1 = 1/P+1;
P2 = 1/P-1;
% A
d0 = 2*P1*ones(1,n);
dpm1 = -1*ones(1,n-1);
A = diag(d0,0)+diag(dpm1,-1)+diag(dpm1,1);
A(1,1) = b1*P1+h*a1;A(1,2) = -b1;
A(n,n) = b2*P1+h*a2;A(n,n-1) = -b2;
% R
R = zeros(n,1);
R(1) = (b1*P2-h*a1)*u(1)+b1*u(2)+2*h*c1;
R(n) = b2*u(n-1)+(b2*P2-h*a2)*u(n)+2*h*c2;
R(2:n-1) = u(1:n-2)+u(3:n)+2*P2*u(2:n-1);
% 循环迭代下一时刻
time = 0;
end_time = 0.5;
loop = 0;
pic = plot(nan,nan,'b-','LineWidth',1.5);
grid on;
xlim([0,1]);
ylim([0,1]);
time_title = title('time = 0.000000');
while time < end_time
    % 循环10次刷新一次图
    if mod(loop,10)==0
        set(pic,'XData',x,'YData',u);
        set(time_title,'String',sprintf('time = %f',time));
        drawnow;
    end
    % 下一时刻,追赶法
    u = triple_chace(A,R);
    % 新的R
    R(1) = (b1*P2-h*a1)*u(1)+b1*u(2)+2*h*c1;
    R(n) = b2*u(n-1)+(b2*P2-h*a2)*u(n)+2*h*c2;
    R(2:n-1) = u(1:n-2)+u(3:n)+2*P2*u(2:n-1);
    % 计数
    pause(4*dt);
    loop = loop + 1;
    time = time + dt;
end


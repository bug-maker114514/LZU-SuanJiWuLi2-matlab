clear;clc;clear all;

% 解波动方程u_tt=a^2u_xx
% 显然波速c = a,f = 0
% 初始条件u=0,u_t=0
% 边界条件u(0)=0,u(L)=2sin{\omegat}

% 可变参数
a = 1;omega = 2*pi;L = pi;
% 参数
h = 0.01;dt = 0.001;c = a;
P = (dt*c/h)^2;% 满足P<1收敛
f = 0;
% 变量x,初始条件两个u都是0
x = 0:h:L;
n = length(x);
u_old = zeros(1,n);
u_new = zeros(1,n);
% 第三类边界条件参数
a1 = 1;a2 = 1;
b1 = 0;b2 = 0;
c1 = 0;c2 = @(t) 2*sin(omega*t);
% 循环迭代下一时刻
time = 0;
end_time = 100;
loop = 0;
pic = plot(nan,nan,'b-','LineWidth',1.5);
xlim([-0.2,L+0.2]);
ylim([-10,10]);
grid on;
time_title = title('time = 0.000000');
while time < end_time
    % 循环20次刷新一次图
    if mod(loop,20)==0
        set(pic,'XData',x,'YData',u_old);
        set(time_title,'String',sprintf('time = %f',time));
        drawnow;
    end
    % 下一时刻
    u(2:n-1) = 2*(1-P)*u_new(2:n-1)+P*(u_new(1:n-2)+u_new(3:n))+dt^2*f-u_old(2:n-1);
    u(1) = (2*h*c1+4*b1*u(2)-b1*u(3))/(2*h*a1+3*b1);
    u(n) = (2*h*c2(time)+4*b2*u(n-1)-b2*u(n-2))/(2*h*a2+3*b2);
    % 更新u_old和u_new
    u_old = u_new;
    u_new = u;
    % 计数
    %pause(dt);
    loop = loop + 1;
    time = time + dt;
end

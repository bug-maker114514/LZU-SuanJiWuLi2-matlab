clear;clc;close all;

% D=a^2=10,f=0,边界条件u(0)=u(20)=0
% 初始条件u(x)=1,10<=x<=11,其他地方u=0

% 参数，变量，初始条件，边界条件
f = 0; D = 10;
h = 0.1; dt = 4*10^(-4);
% dt<h^2/2D=5*10^(-4)
x = 0:h:20;
n = length(x);
u = zeros(1,n);
u(101:111) = 1;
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
    % 循环100次刷新一次图
    if mod(loop,100)==0
        set(pic,'XData',x,'YData',u);
        set(time_title,'String',sprintf('time = %f',time));
        drawnow;
    end
    % 下一时刻
    u = d1kuosan_p1(u,D,f,h,dt);
    pause(10*dt);
    loop = loop + 1;
    time = time + dt;
end


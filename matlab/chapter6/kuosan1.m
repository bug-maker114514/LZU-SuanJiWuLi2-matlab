clear;clc;close all;

% f=0,D=1,边界条件u(0)=u(1)=0
% 初始条件t=0,u=很长式子

% 参数，变量,初始条件，边界条件
f = 0; D = 1;
h = 0.01; dt = 4.*10^(-5);
% dt<h^2/2D稳定
x = 0:h:1;
u = exp(-20.*(x-1./2).^2)-exp(-20.*(x-3./2).^2)-exp(-20.*(x+1./2).^2);
n = length(x);
u(1) = 0; u(n) = 0;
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


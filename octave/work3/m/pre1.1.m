clear;clc;close all;

# 解离散化后的模型一
# 初始条件选择u,v处处为0

# 参数设定

epsilon = 0.02;
h = 0.1;
tau = 0.1;

# 边界设定

x = 0:h:10;
y = 0:h:10;
M = length(x);
N = length(y);

# 求解对象、初始条件

u = zeros(M,N);
v = zeros(M,N);

# 匿名函数（多项式部分）

g1 = @(u,v) -1/epsilon*u*(u-1)*(u-(v+0.07)/0.84)
g2 = @(u,v) 0*(0<=u&&u<=1/3)+(1-6.75*u*(u-1)^2)*(1/3<u&&u<=1)+1*(u>1)+v

# 设定循环条件

time = 0;
end_time = 100;
loop_times = 0;

# 绘图初始化

pic = plot(nan,nan,'b-','LineWidth',1.5);
xlim([-0.2,10+0.2]);
ylim([-0.2,10+0.2]);
grid on;
time_title = title('time = 0.000000');

# 循环

while time < end_time
    # 循环一次刷新一次图,三维图还是二维图？
    if mod(loop_time,draw) == 0
        set(pic,'XData',x,'YData',u_old);
        set(time_title,'String',sprintf('time = %f',time));
        drawnow;



    end
end

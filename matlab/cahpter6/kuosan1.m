clear;clc;

% 初始化
f = 0;D = 1;
h = 0.01;dt = 10^(-5);
x = (0:h:1);
n = length(x);
% 初始条件
u = exp(-20.*(x-1./2).^2)-exp(-20.*(x-3./2).^2)-exp(-20.*(x+1./2).^2);
% 边界条件
u(1) = 0; u(n) = 0;
% 循环动画
t = 0;
new_u = zeros(1,n);
pic = plot(nan,nan,'b-');
ylim([0,1]);
draw = 0;
while t < 0.5
    if draw == 10^(-2)
        set(pic,'XData',x,'YData',u);
        drawnow;
        draw = 0;
    end
    t = t + dt;
    draw = draw + dt;
    pause(dt.*100);
    for i = 2:n-1
        new_u(i) = u(i) + dt.*(D./h.^2.*(u(i+1)+u(i-1)-2.*u(i))+f);
    end
    u = new_u;
end
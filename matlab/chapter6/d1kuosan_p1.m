function new = d1kuosan_p1(u,D,f,h,dt)
    n = length(u);
    % 判断D,f是否标量并转换为矢量
    if isscalar(f)
        f = f.*ones(1,n);
    end
    if isscalar(D)
        D = D.*ones(1,n);
    end
    % 计算下一时刻
    new = zeros(1,n);
    new(1) = u(1);
    new(n) = u(n);
    new(2:n-1) = u(2:n-1)+dt.*(f(2:n-1)+D(2:n-1)./h.^2.*(u(3:n)+u(1:n-2)-2.*u(2:n-1)));


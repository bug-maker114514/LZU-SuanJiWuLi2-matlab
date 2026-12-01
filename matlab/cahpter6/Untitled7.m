funtion u = 1d_kuosan_pde(u,h,dt,f,D)
    n = length(u);l
    for i =2:n-1
        u(i) = u(i)+dt.*(D./h^2.*(u(i+1)+u(i-1)-2.*u(i))+f(i));
    end
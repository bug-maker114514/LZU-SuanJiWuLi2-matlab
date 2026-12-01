function u = gauss_omega_pde(u,f,h)
    [m,n] = size(u);
    omega = 2 - sqrt(2).*pi.*sqrt(1./m^2+1./n^2);
    for i = 2:m-1
        for j = 2:n-1
            u(i,j) = omega./4.*(u(i,j-1)+u(i,j+1)+u(i-1,j)+u(i+1,j)-h^2.*f(i,j))+(1-omega).*u(i,j);
        end
    end
    old = u;
    while true
        for i = 2:m-1
            for j = 2:n-1
                u(i,j) = omega./4.*(u(i,j-1)+u(i,j+1)+u(i-1,j)+u(i+1,j)-h^2.*f(i,j))+(1-omega).*u(i,j);
            end
        end
        new = u;
        if norm(new-old)<10^(-6)
            break;
        end
        old = new;
    end
    
        
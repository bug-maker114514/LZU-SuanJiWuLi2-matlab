function x = jacobian(A,b)
    n = length(A);
    g = zeros(n,n);
    d = zeros(n,1);
    for i = 1:n
        g(i,1:n) = -A(i,1:n)./A(i,i);
        g(i,i)=0;
        d(i) = b(i)./A(i,i);
    end
    x = ones(n,1);
    x = g*x+d;
    old = x;
    while true
        x = g*x+d;
        new = x;
        if norm(new-old)<10^(-6)
            break;
        end
        old = new;
    end
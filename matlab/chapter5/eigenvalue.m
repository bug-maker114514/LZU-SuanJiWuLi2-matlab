function [lambda,i] = eigenvalue(A)
    n = length(A);
    I = eye(n);
    % 找搜索范围上下限
    low = -1;
    high = 1000;
    % 在范围内搜索
    k = low;
    tol = 10^(-6);
    lambda = zeros(1,200);
    i = 0;
    while true
        D_old = triple_determinant(A-k*eye(n));
        dk = 0.1;
        while true
            k = k + dk;
            D_new = triple_determinant(A-k*eye(n));
            if abs(dk) < tol
                break;
            end
            if D_old*D_new < 0
                k = k - dk;
                dk = dk/2;
            end
            if k > high
                break;
            end
        end
        if k > high
            break;
        end
        i = i + 1;
        lambda(i) = k;
        k = k + dk;
    end

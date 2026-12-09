clear;clc;

A = [2,1,2;...
     5,-1,1;...
     1,-3,-4];
b = [5;8;-4];
x1 = gauss([A,b]);
[L,U,x2] = LU(A,b);
disp(x1);
disp(x2);
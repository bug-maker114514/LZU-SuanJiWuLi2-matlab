clear;clc;
A1 = [5,-2,1;...
      1,5,-3;...
      2,1,-5];
b1 = [4;2;-11];
[x3,loop] = jacobian_loop(A1,b1);
disp(x3);
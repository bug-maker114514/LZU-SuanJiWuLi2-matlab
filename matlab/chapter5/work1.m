clear;clc;
A = [-1 2 -2;3 -1 4;2 -3 -2];
b = [-1;7;0];
x1 = gauss([A,b]);% 高斯消元
[L,U,x2] = LU(A,b);% LU分解
disp(x1);
disp(x2);
% 第一行换成三行相加，，再调换二三行，达到严格对角占优
A = [4 -2 0;2 -3 -2;3 -1 4];
b = [6;0;7];
[x3,loop] = jacobian_loop(A,b);% 迭代
disp(x3);
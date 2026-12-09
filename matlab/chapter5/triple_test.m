clear;clc;
A = [2,-1,0,0;-1,3,-2,0;0,-1,2,-1;0,0,-3,5];
b = [6,1,0,1]';
x = triple_chace(A,b);
disp(x);

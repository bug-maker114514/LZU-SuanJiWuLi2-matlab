clear;clc;
% 乘
A = rand(3,3);
B = rand(3,2);
C = rand(2,3);
M = C*A^2*B
% 加减
A = [1,2,3,4];
B = [9,8,7,6];
C = A + B
C = plus(A,B)
C = B - A
C = minus(B,A)
A = [1:1:4];
b = 1;
A + b
plus(A,b)
b - A
minus(b,A)
% 点乘
A = [1 2 3];
B = [4 5 6];
A.*B
C = [1 2;3 4];
D = [4 3;2 1];
C.*D
% 乘
X = [1 2;3 4];
Y = [5 6;7 8];
X*Y
A = [1 2 3;1 2 3;1 2 3];
B = [1 2 3]';
A*B
% 乘方
A = [2 2;2 2];
A.^2
A^2
A = [1 2 1;4 2 2;2 4 1];
A^(-1)
inv(A)
% 内积
A = [5 6 7];
B = [7 8 9];
dot(A,B)
A*B'
sum(A.*B)
% 外积
cross(A,B)
% 点除
A = [2 4 6];
B = [4 8 12];
A./B
A.\B
B./A
B.\A
% 左除右除
A = rand(3)
B = rand(3)
c = A\B
d = B/A
w = (B/A)'
t = A'\B'
% 用左除右除解方程
A = [8 1 6;3 5 7;4 9 2];
b = [1;2;3];
X = A\b
X1 = b'/A
% 特征值特征向量
A = [1 2 3;4 7 6;7 8 5];
[V,D] = eig(A);
V
D
% LU分解
A = [8 1 6;3 5 7;4 9 2];
b = [1;2;3];
[L U P] = lu(A);
L
U
P
x = U\(L\P*b)
% 迹、秩、和、最大、最小、平均、行列式
A = rand(3,3)
trace(A)
rank(A)
sum(A)
max(A)
min(A)
mean(A)
det(A)
% 范数
A = [0 -1 2 -3 4];
norm(A,1)
norm(A,2)
norm(A,"inf")

function [h, k, r] = FitCircle(points,center)
   
    % 提取所有值为 1 的像素点坐标
    [rows, cols] = find(points == 1);  % 返回的 rows 和 cols 分别是 y 和 x 坐标
    
    % 计算每个点到圆心的距离
    distances = sqrt((cols - center(1)).^2 + (rows - center(2)).^2);
    
    % 找到距离最远的点（即最外圈的点）
    [~, idx] = sort(distances, 'descend');  % 按照距离排序，选出最远的点
    
    % 选取前 N 个最远的点来进行拟合
    N = 20;  % 假设选择最远的 100 个点
    outerRows = rows(idx(1:N));
    outerCols = cols(idx(1:N));
    
    % 构造矩阵 A 和 b
    A = [-2*outerCols, -2*outerRows, ones(N, 1)];
    b = -(outerCols.^2 + outerRows.^2);
    
    % 使用最小二乘法求解 Ax = b，得到 x = [h, k, r^2]
    x = A \ b;
    
    % 圆心 (h, k)
    h = x(1);
    k = x(2);
    
    % 半径 r
    r = sqrt(h^2 + k^2 - x(3));

end
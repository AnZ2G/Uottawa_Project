
close all;

%%
%找RGB三点


% 读取图像
rgbImage = imread('im1.jpg');

figure;
imshow(rgbImage);
hold on;

% 分离 RGB 通道
R = rgbImage(:, :, 1); % 红色通道
G = rgbImage(:, :, 2); % 绿色通道
B = rgbImage(:, :, 3); % 蓝色通道

% 提取红点
redMask = R > 230 & R < 256 & G > 80 & G < 120 & B > 95 & B < 140;

% 提取绿点
greenMask = R > 10 & R < 70 & G > 160 & G < 185 & B > 125 & B < 150;

% 提取蓝点
blueMask = R > 0 & R < 40 & G > 80 & G < 110 & B > 160 & B < 205;

% 可视化掩膜
figure;
subplot(1, 3, 1); imshow(redMask); title('红色点');
subplot(1, 3, 2); imshow(greenMask); title('绿色点');
subplot(1, 3, 3); imshow(blueMask); title('蓝色点');

% 计算红色点中心
redStats = regionprops(redMask, 'Centroid');
redCenter = redStats.Centroid; % 单一质心

% 计算绿色点中心
greenStats = regionprops(greenMask, 'Centroid');
greenCenter = greenStats.Centroid; % 单一质心

% 计算蓝色点中心
blueStats = regionprops(blueMask, 'Centroid');
blueCenter = blueStats.Centroid; % 单一质心

% 可视化中心点
figure;
imshow(rgbImage); hold on;
plot(redCenter(1), redCenter(2), 'ro', 'MarkerSize', 10, 'LineWidth', 2);
plot(greenCenter(1), greenCenter(2), 'go', 'MarkerSize', 10, 'LineWidth', 2);
plot(blueCenter(1), blueCenter(2), 'bo', 'MarkerSize', 10, 'LineWidth', 2);
hold off;


% 对每个瓶盖的点集进行圆拟合

% 拟合瓶盖1
[a1, b1, r1] = FitCircle(redMask,redCenter);
fprintf('瓶盖1的圆心坐标: (%.2f, %.2f), 半径: %.2f\n', a1, b1, r1);

% 拟合瓶盖2
[a2, b2, r2] = FitCircle(greenMask,greenCenter);
fprintf('瓶盖2的圆心坐标: (%.2f, %.2f), 半径: %.2f\n', a2, b2, r2);

% 拟合瓶盖3
[a3, b3, r3] = FitCircle(blueMask,blueCenter);
fprintf('瓶盖3的圆心坐标: (%.2f, %.2f), 半径: %.2f\n', a3, b3, r3);


% 可视化瓶盖1的拟合圆
theta = linspace(0, 2*pi, 100);  % 生成圆的角度
xCircle1 = a1 + r1 * cos(theta);  % 瓶盖1的拟合圆的 x 坐标
yCircle1 = b1 + r1 * sin(theta);  % 瓶盖1的拟合圆的 y 坐标

% 可视化瓶盖2的拟合圆
xCircle2 = a2 + r2 * cos(theta);  % 瓶盖2的拟合圆的 x 坐标
yCircle2 = b2 + r2 * sin(theta);  % 瓶盖2的拟合圆的 y 坐标

% 可视化瓶盖3的拟合圆
xCircle3 = a3 + r3 * cos(theta);  % 瓶盖3的拟合圆的 x 坐标
yCircle3 = b3 + r3 * sin(theta);  % 瓶盖3的拟合圆的 y 坐标

% 绘制所有瓶盖的点和拟合圆
figure;
imshow(rgbImage); hold on;
plot(xCircle1, yCircle1, 'g-', 'LineWidth', 2);  % 瓶盖1的拟合圆

plot(xCircle2, yCircle2, 'b-', 'LineWidth', 2);  % 瓶盖2的拟合圆

plot(xCircle3, yCircle3, 'r-', 'LineWidth', 2);  % 瓶盖3的拟合圆

hold off;



%%
% 角点检测

% 读取校正图像
image = imread('im1.jpg');

image = rgb2gray(image);


% 使用 Harris 角点检测
corners = corner(image, 'Harris', 350);


% 显示结果
figure;
imshow(image);
hold on;
plot(corners(:,1), corners(:,2), 'r*');
hold off;

%%聚类

% 假设 `corners` 是初步检测到的角点，大小为 Nx2
epsilon = 8; % 距离阈值（聚类半径）
minPoints = 3; % 每个簇的最小点数，设置为1表示允许孤立点

% 使用 MATLAB 的 DBSCAN 实现聚类
labels = dbscan(corners, epsilon, minPoints);

% 聚类中心的计算
uniqueLabels = unique(labels(labels > 0)); % 去掉噪声点（-1）
clusterCenters = zeros(numel(uniqueLabels), 2);

for i = 1:numel(uniqueLabels)
    clusterCenters(i, :) = mean(corners(labels == uniqueLabels(i), :), 1); % 计算每簇中心
end

% figure;
% % 可视化结果
% imshow(image); hold on;
% 
% % 原始角点
% plot(corners(:, 1), corners(:, 2), 'b*');
% 
% % 聚类中心
% plot(clusterCenters(:, 1), clusterCenters(:, 2), 'ro', 'MarkerSize', 10, 'LineWidth', 2);
% 
% % 标注每个聚类
% for i = 1:size(clusterCenters, 1)
%     text(clusterCenters(i, 1), clusterCenters(i, 2), sprintf('Cluster %d', i), 'Color', 'r');
% end
% 
% hold off;

%%

%RGB与角点融合

d_min = 50; % 距离阈值

RGBcenter = [redCenter;greenCenter;blueCenter];
distances = zeros(size(clusterCenters, 1), size(RGBcenter, 1));
for i = 1:size(RGBcenter, 1)
    distances(:, i) = sqrt((clusterCenters(:, 1) - RGBcenter(i, 1)).^2 + ...
                           (clusterCenters(:, 2) - RGBcenter(i, 2)).^2);
end

% Step 2: 找到需要移除的点
toRemove = any(distances < d_min, 2); % 判断是否距离小于 d_min

% Step 3: 移除这些点
clusterCentersUpdated = clusterCenters(~toRemove, :);

% Step 4: 将新角点合并到更新后的角点集合
clusterCentersFinal = [clusterCentersUpdated; RGBcenter];

% 输入：未排序的角点数据 (77x2 数组)
unsortedPoints = clusterCentersFinal; % 77 x 2

% 获取棋盘规格
numRows = 7; % 行数
numCols = 11; % 列数

% 设置误差阈值，用于区分不同的行
rowTolerance = 30; % 根据像素距离调整，表示 y 坐标分组的容差

% 按 y 坐标对点进行分组
sortedPoints = zeros(size(unsortedPoints)); % 用于存储排序后的点
rowIndices = zeros(numRows, 1); % 每行的起始索引

% 按 y 坐标排序
[~, sortIdx] = sort(unsortedPoints(:, 2)); % 按 y 坐标排序
sortedByY = unsortedPoints(sortIdx, :);

% 初始化分组
rowIndex = 1;
rowStart = 1; % 当前行起始点索引
for i = 2:size(sortedByY, 1)
    if abs(sortedByY(i, 2) - sortedByY(rowStart, 2)) > rowTolerance
        % 当前点与起始点 y 坐标差超过容差，说明进入下一行
        rowIndices(rowIndex) = rowStart; % 保存行起点
        rowIndex = rowIndex + 1;
        rowStart = i;
    end
end
rowIndices(rowIndex) = rowStart; % 最后一行的起点

% 按 x 坐标对每行点排序
currentIndex = 1;
for row = 1:numRows
    % 当前行的点范围
    if row < numRows
        rowRange = rowIndices(row):(rowIndices(row+1)-1);
    else
        rowRange = rowIndices(row):size(sortedByY, 1);
    end

    % 获取当前行的点并按 x 坐标排序
    currentRowPoints = sortedByY(rowRange, :);
    [~, sortIdxX] = sort(currentRowPoints(:, 1)); % 按 x 坐标排序
    sortedRowPoints = currentRowPoints(sortIdxX, :);

    % 存储排序结果
    sortedPoints(currentIndex:currentIndex+numCols-1, :) = sortedRowPoints;
    currentIndex = currentIndex + numCols;
end

% 输出：sortedPoints 为按行优先顺序排列的点

% 可视化结果
figure;
imshow(image); hold on;

% % 原始角点
% plot(corners(:, 1), corners(:, 2), 'b*');

% 聚类中心
plot(sortedPoints(:, 1), sortedPoints(:, 2), 'ro', 'MarkerSize', 10, 'LineWidth', 2);

% 标注每个聚类
for i = 1:size(sortedPoints, 1)
    text(sortedPoints(i, 1), sortedPoints(i, 2), sprintf('Cluster %d', i), 'Color', 'r');
end

hold off;

%%

%矫正

% 给定四个角点的坐标
corner_top_left = [80, 10];     % 左上角
corner_top_right = [1790, 10];  % 右上角
corner_bottom_left = [80, 1050]; % 左下角
corner_bottom_right = [1790, 1050]; % 右下角

% 水平和垂直方向上的点数
num_cols = 11;  % 包括左右两个边，总共 11 列
num_rows = 7;   % 包括上下两个边，总共 7 行

% 计算每一行和每一列的间隔
dx = (corner_top_right(1) - corner_top_left(1)) / (num_cols - 1);
dy = (corner_bottom_left(2) - corner_top_left(2)) / (num_rows - 1);

% 生成理想图像的控制点 (ideal_points)
ideal_points = zeros(num_rows * num_cols, 2); % 77个点

% 填充 ideal_points 数组
index = 1;  % 初始化索引
for row = 1:num_rows
    for col = 1:num_cols
        % 计算每个点的 x 和 y 坐标
        x = corner_top_left(1) + (col - 1) * dx;
        y = corner_top_left(2) + (row - 1) * dy;

        % 将坐标存储在 ideal_points 数组中
        ideal_points(index, :) = [x, y];
        index = index + 1;
    end
end

%%

Image = imread('im2.jpg');

% 假设已知畸变图像的9个控制点坐标
% distorted_points 为畸变图像中的9个点
% ideal_points 为理想图像中的9个点（未畸变图像）
distorted_points = sortedPoints;

% 计算变换矩阵
tform = fitgeotrans(distorted_points, ideal_points, 'polynomial',4);
transimg = imwarp(Image, tform);


% 3. 显示矫正后的图像
figure;
imshow(transimg);
title('矫正后的图像');

% 获取矫正图像的尺寸
[transHeight, transWidth, transChannels] = size(transimg);

% 创建黑色背景
backgroundHeight = 1080;
backgroundWidth = 1920;
output_image = zeros(backgroundHeight, backgroundWidth, 3, 'uint8'); % 黑色背景

% 计算插入位置
startRow = round((backgroundHeight - transHeight) / 2) + 1; % 起始行
startCol = round((backgroundWidth - transWidth) / 2) + 1;  % 起始列

% 确保矫正图像的范围不超出背景
if startRow < 1
    trimTop = 1 - startRow; % 需要裁剪的顶部行数
    transimg = transimg(trimTop+1:end, :, :);
    startRow = 1;
end

if startCol < 1
    trimLeft = 1 - startCol; % 需要裁剪的左侧列数
    transimg = transimg(:, trimLeft+1:end, :);
    startCol = 1;
end

endRow = startRow + size(transimg, 1) - 1;
endCol = startCol + size(transimg, 2) - 1;

if endRow > backgroundHeight
    trimBottom = endRow - backgroundHeight; % 需要裁剪的底部行数
    transimg = transimg(1:end-trimBottom, :, :);
    endRow = backgroundHeight;
end

if endCol > backgroundWidth
    trimRight = endCol - backgroundWidth; % 需要裁剪的右侧列数
    transimg = transimg(:, 1:end-trimRight, :);
    endCol = backgroundWidth;
end

% 将矫正图像放入黑色背景
output_image(startRow:endRow, startCol:endCol, :) = transimg;

% 保存结果
imwrite(output_image, 'cali_im1.jpg');

% 显示矫正后的图像
figure;
imshow(output_image);
title('矫正后的图像嵌入黑色背景（裁剪超出部分）');

close all;

%%

% 加载图像
img = imread('cali_im2.jpg');

% 创建一个存放颜色RGB和名称的结构
colorsRGB = struct('Name', {}, 'RGB', []);

% 填充数据
colorsRGB(1) = struct('Name', 'red', 'RGB', [240, 110, 130]);
colorsRGB(2) = struct('Name', 'green', 'RGB', [35, 170, 140]);
colorsRGB(3) = struct('Name', 'blue', 'RGB', [20, 95, 185]);

% 创建结构体
colors = struct('Name', {}, 'RGB', []);

% 填充数据
colors(1) = struct('Name', 'red', 'RGB', [220, 65, 110]);
colors(2) = struct('Name', 'green', 'RGB', [5, 145, 130]);
colors(3) = struct('Name', 'blue', 'RGB', [25, 60, 135]);
colors(4) = struct('Name', 'yellow', 'RGB', [250, 230, 150]);
colors(5) = struct('Name', 'Orange', 'RGB', [250, 175, 140]);
colors(6) = struct('Name', 'Pink', 'RGB', [240, 160, 200]);
colors(7) = struct('Name', 'Cyan', 'RGB', [10, 180, 235]);


% 显示原图
figure;
imshow(img);
title('Original Image');


% 2. 应用高斯滤波
sigma = 2; % 标准差
smoothedImg = imgaussfilt(img, sigma);

% 转换为 HSV 空间
hsvImg = rgb2hsv(smoothedImg);
hChannel = hsvImg(:, :, 1); % 提取 H 通道
SChannel = hsvImg(:, :, 2);
vChannel = hsvImg(:, :, 3);

% 可视化 H 通道
figure;
imshow(SChannel, []);
title('S Channel');

%%

%找RGB三点

% 2. 应用高斯滤波
sigma = 2; % 标准差
smoothedImg = imgaussfilt(SChannel, sigma);

% % 3. 显示结果
% figure;
% subplot(1, 2, 1);
% imshow(grayImg);
% title('Original Image');
% 
% subplot(1, 2, 2);
% imshow(smoothedImg);
% title('Gaussian Smoothed Image');



% 3. 检测RGB
% 'Sensitivity' 决定检测的敏感程度，'EdgeThreshold' 调整边缘检测的阈值
[centersAXIS, radiiAXIS] = imfindcircles(smoothedImg, [13 25], ...
    'ObjectPolarity', 'bright', 'Sensitivity', 0.80);

[centersCAP, radiiCAP] = imfindcircles(smoothedImg, [25 50], ...
    'ObjectPolarity', 'bright', 'Sensitivity', 0.70);

RGBaxis = GetRGB(img,centersAXIS,radiiAXIS);
RGBcap = GetRGB(img,centersCAP,radiiCAP);
Coloraxis = GetColor(RGBaxis,colorsRGB);
Colorcap = GetColor(RGBcap,colors);


% 假设 colorRGB 和 colorCAP 已经通过 GetColor 计算得出
% colorRGB 和 colorCAP 分别是每个圆的 RGB 颜色，格式为 N x 3 矩阵

% 4. 显示检测结果
figure;

% (1) 显示第一个检测结果（centersRGB 和 radiiRGB）
imshow(img);
hold on;
viscircles(centersAXIS, radiiAXIS, 'EdgeColor', 'b');

% 在每个圆心位置标注颜色，并将标签放置在圆的右侧，带有一定间隙
gap = 10;  % 设置标签和圆之间的间隙，单位为像素
for i = 1:size(centersAXIS, 1)
    % 生成颜色标签字符串
    rgbStr = sprintf('RGB: [%d, %d, %d]', round(RGBaxis(i, 1)), round(RGBaxis(i, 2)), round(RGBaxis(i, 3)));
    % 在圆的右侧位置标注（x + 半径 + 间隙, y），并将标签颜色设置为红色
    text(centersAXIS(i, 1) + radiiAXIS(i) + gap, centersAXIS(i, 2), rgbStr, ...
        'Color', 'r', 'FontSize', 12, 'HorizontalAlignment', 'left', 'VerticalAlignment', 'middle');
end

title('Detected Circles with RGB Labels');
hold off;

% (2) 显示第二个检测结果（centersCAP 和 radiiCAP）
figure;
imshow(img);
hold on;
viscircles(centersCAP, radiiCAP, 'EdgeColor', 'b');

% 在每个圆心位置标注颜色，并将标签放置在圆的右侧，带有一定间隙
for i = 1:size(centersCAP, 1)
    % 生成颜色标签字符串
    rgbStr = sprintf('RGB: [%d, %d, %d]', round(RGBcap(i, 1)), round(RGBcap(i, 2)), round(RGBcap(i, 3)));
    % 在圆的右侧位置标注（x + 半径 + 间隙, y），并将标签颜色设置为红色
    text(centersCAP(i, 1) + radiiCAP(i) + gap, centersCAP(i, 2), rgbStr, ...
        'Color', 'r', 'FontSize', 12, 'HorizontalAlignment', 'left', 'VerticalAlignment', 'middle');
end

title('Detected Circles with RGB Labels');
hold off;

% 4. 显示检测结果
figure;

% (1) 显示第一个检测结果（centersRGB 和 radiiRGB）
imshow(img);
hold on;
viscircles(centersAXIS, radiiAXIS, 'EdgeColor', 'b');

% 在每个圆心位置标注颜色，并将标签放置在圆的右侧，带有一定间隙
gap = 10;  % 设置标签和圆之间的间隙，单位为像素
for i = 1:size(centersAXIS, 1)
    % 生成颜色标签字符串
    Str = Coloraxis(i);
    % 在圆的右侧位置标注（x + 半径 + 间隙, y），并将标签颜色设置为红色
    text(centersAXIS(i, 1) + radiiAXIS(i) + gap, centersAXIS(i, 2), Str, ...
        'Color', 'r', 'FontSize', 12, 'HorizontalAlignment', 'left', 'VerticalAlignment', 'middle');
end

title('Detected Circles with RGB Labels');
hold off;

% (2) 显示第二个检测结果（centersCAP 和 radiiCAP）
figure;
imshow(img);
hold on;
viscircles(centersCAP, radiiCAP, 'EdgeColor', 'b');

% 在每个圆心位置标注颜色，并将标签放置在圆的右侧，带有一定间隙
for i = 1:size(centersCAP, 1)
    % 生成颜色标签字符串
    Str = Colorcap(i);
    % 在圆的右侧位置标注（x + 半径 + 间隙, y），并将标签颜色设置为红色
    text(centersCAP(i, 1) + radiiCAP(i) + gap, centersCAP(i, 2), Str, ...
        'Color', 'r', 'FontSize', 12, 'HorizontalAlignment', 'left', 'VerticalAlignment', 'middle');
end

title('Detected Circles with RGB Labels');
hold off;


    % Obtain the color of the origin point.
    red_idx = find(strcmp(Coloraxis, 'red'), 1);
    green_idx = find(strcmp(Coloraxis, 'green'), 1);
    blue_idx = find(strcmp(Coloraxis, 'blue'), 1);
    P_red = centersAXIS(red_idx, :); 
    P_green = centersAXIS(green_idx, :);
    P_blue = centersAXIS(blue_idx, :);
    
    % Set the Unit length as 100mm
    Unitlength = 100;
    
    % Calculate the basis vectors of the new coordinate system.
    vec_y = P_green - P_red;
    vec_y = vec_y / Unitlength;
    
    vec_x = P_blue - P_red;
    vec_x = vec_x / Unitlength;
    
    % Obtain the coordinate transformation matrix.
    OriginPoint = P_red;
    transformMatrix = [vec_x; vec_y];

transformData = BuildCoordinateSystem(centersAXIS, Coloraxis);
centersNEW = ConvertCoordinates(centersCAP, transformData);

% 计算 vec_x 的长度（模长）
length_vec_x = norm(vec_x);

% 对 radiiCAP 中的每个长度进行转换，按 vec_x 的长度进行缩放
radii_new = radiiCAP / length_vec_x;

% (2) 显示第二个检测结果（centersCAP 和 radiiCAP）
figure;
imshow(img);
hold on;
viscircles(centersCAP, radiiCAP, 'EdgeColor', 'b');

gap = 10;  % 设置标签和圆之间的间隙，单位为像素
for i = 1:size(centersCAP, 1)
    % 直接使用 Colorcap(i) 作为颜色标签
    colorStr = sprintf('Color: %s', Colorcap{i});  % 如果 Colorcap 是 cell 数组
    
    % 如果 Colorcap 不是 cell 数组，直接使用如下：
    % colorStr = sprintf('Color: %s', Colorcap(i));

    % 生成坐标字符串
    coordsStr = sprintf('Coord: (%.2f, %.2f)', centersNEW(i, 1), centersNEW(i, 2));
    
    % 生成半径字符串
    radiusStr = sprintf('Radius: %.2f', radii_new(i));
    
    % 组合为多行文本
    labelStr = sprintf('%s\n%s\n%s', colorStr, coordsStr, radiusStr);
    
    % 在圆的右侧位置标注文本，并设置标签颜色
    text(centersCAP(i, 1) + radii_new(i) + gap, centersCAP(i, 2), labelStr, ...
        'Color', 'r', 'FontSize', 10, 'HorizontalAlignment', 'left', 'VerticalAlignment', 'middle');
end

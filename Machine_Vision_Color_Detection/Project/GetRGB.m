function [colors] = GetRGB(Img, centers, radii)
%GETCOLOR 计算每个圆的平均颜色
% 输入参数:
%   Img     - 彩色图像 (H x W x 3)
%   centers - 圆心坐标 (N x 2), 每行 [x, y]
%   radii   - 圆的半径 (N x 1)
% 输出参数:
%   colors  - 圆的颜色 (N x 3), 每行 [R, G, B]

    % 初始化输出矩阵
    numCircles = size(centers, 1);
    colors = zeros(numCircles, 3); % 每行存储 [R, G, B]

    % 获取图像尺寸
    [rows, cols, ~] = size(Img);

    % 遍历每个圆，计算颜色
    for i = 1:numCircles
        % 当前圆的圆心和半径
        x = centers(i, 1);
        y = centers(i, 2);
        r = radii(i);

        % 创建一个掩码
        [X, Y] = meshgrid(1:cols, 1:rows);
        mask = (X - x).^2 + (Y - y).^2 <= r^2;

        % 提取掩码内的像素值
        redChannel = Img(:, :, 1);
        greenChannel = Img(:, :, 2);
        blueChannel = Img(:, :, 3);

        % 计算平均值，忽略空掩码情况
        if any(mask(:))
            meanRed = mean(redChannel(mask));
            meanGreen = mean(greenChannel(mask));
            meanBlue = mean(blueChannel(mask));
            colors(i, :) = [meanRed, meanGreen, meanBlue];
        else
            % 如果掩码为空（可能圆超出边界），填充 NaN
            colors(i, :) = [NaN, NaN, NaN];
        end
    end
end
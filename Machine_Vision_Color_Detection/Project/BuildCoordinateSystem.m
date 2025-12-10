function transformData = BuildCoordinateSystem(centersAXIS, Coloraxis)

    % 提取颜色索引
    red_idx = find(strcmp(Coloraxis, 'red'), 1);
    green_idx = find(strcmp(Coloraxis, 'green'), 1);
    blue_idx = find(strcmp(Coloraxis, 'blue'), 1);

    Unitlength = 100;

    % 获取颜色对应的点
    P_red = centersAXIS(red_idx, :);   % 红色点 (原点)
    P_green = centersAXIS(green_idx, :); % 绿色点 (y 轴)
    P_blue = centersAXIS(blue_idx, :);  % 蓝色点 (x 轴)

    % 新坐标系基向量
    vec_y = P_green - P_red; % y 轴方向
    vec_y = vec_y / Unitlength; % 单位化

    vec_x = P_blue - P_red; % x 轴方向
    vec_x = vec_x / Unitlength; % 单位化

    % 构建变换矩阵（列为基向量）
    transformMatrix = [vec_x; vec_y]'; % 2x2 矩阵

    % 存储中间变量
    transformData.origin = P_red; % 原点
    transformData.transformMatrix = transformMatrix; % 变换矩阵
end

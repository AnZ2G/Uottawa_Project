function new_coords = ConvertCoordinates(xy_coords, transformData)
    % 提取中间变量
    origin = transformData.origin; % 原点
    transformMatrix = transformData.transformMatrix; % 变换矩阵

    % 平移到新原点
    translated_coords = xy_coords - origin;

    % 转换到新坐标系
    new_coords = (transformMatrix \ translated_coords')'; % 转置以保持行格式
end

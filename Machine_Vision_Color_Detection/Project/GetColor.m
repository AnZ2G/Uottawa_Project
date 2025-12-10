function colorNames = GetColor(inputRGB, colorStruct)
    % 输入:
    % inputRGB: nx3 的 RGB 数组
    % colorStruct: 包含 Name 和 RGB 的结构体
    % 输出:
    % colorNames: 颜色名称的 cell 数组，与输入行数相同

    % 获取结构体中的所有 RGB 值
    structRGBs = reshape([colorStruct.RGB], 3, []).';
    
    % 初始化输出
    n = size(inputRGB, 1);
    colorNames = cell(n, 1);
    
    % 遍历输入 RGB 数组
    for i = 1:n
        % 计算当前输入 RGB 和结构体中所有颜色的欧几里得距离
        distances = sqrt(sum((structRGBs - inputRGB(i, :)).^2, 2));
        
        % 找到距离最小的索引
        [~, idx] = min(distances);
        
        % 获取对应的颜色名称
        colorNames{i} = colorStruct(idx).Name;
    end
end
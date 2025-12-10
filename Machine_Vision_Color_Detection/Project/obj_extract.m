function obj_def = obj_extract(image)
%{ 
ELG 5163 Machine Vision Challenge, 2024
Develop your "black box" solution below to process an input image and generate a scene contents descriptor

input:
    - image: raw RGB input image provided (.jpg)

output:
    - obj_def: an array with n+1 rows and 4 columns [(n+1)x4] containing the scene descriptor
	  [n          0      0      0
	   obj1_class obj1_X obj1_Y obj1_radius
	   obj2_class obj2_X obj2_Y obj2_radius
	   ... 
  	   objn_class objn_X objn_Y objn_radius]
	   
	   Example with 3 objects (classes: red, green, blue) in sample image im5
	   	obj_def = {3,0,0,0; 'red',200,300,50; 'green',0,300,50; 'blue',-200,300,50}
		   
		Output "im5.dat" file content
		3,0,0,0
		red,200,300,50
		green,0,300,50
		blue,-200,300,50


usage:

    image = imread('im1.jpg');
    
    obj_def = obj_extract(image);
    
    writecell(obj_def, 'im1.dat');

%}

% *** BEGINNING OF YOUR BLACK BOX SOLUTION ***

    %%

    % The camera calibration points obtained based on the reference image(im1.jpg).
    % If these points have already been obtained, calibration is not performed again. 
    distorted_points = [
        91.25   25.25;
       249.50   18.25;
       415.25   12.75;
       585.40    8.40;
       756.33    7.33;
       933.50   11.50;
      1110.00   12.75;
      1280.75   14.50;
      1452.75   17.50;
      1619.75   23.00;
      1781.00   32.00;
        84.75  191.25;
       243.00  186.50;
       411.75  184.25;
       584.25  184.50;
       757.50  185.25;
       932.50  186.50;
      1108.50  187.00;
      1279.75  187.50;
      1453.50  189.00;
      1623.25  191.75;
      1786.25  197.25;
        80.00  358.75;
       239.50  356.75;
       410.75  356.25;
       584.25  356.75;
       758.50  358.25;
       931.25  359.25;
      1107.00  360.00;
      1278.00  360.50;
      1452.50  361.00;
      1623.75  362.00;
      1789.00  364.75;
        78.25  529.00;
       238.25  529.50;
       410.00  530.00;
       584.00  530.50;
       758.50  531.50;
       930.25  532.25;
      1105.25  532.75;
      1276.50  533.50;
      1450.50  534.25;
      1623.00  535.50;
      1789.00  536.25;
        79.75  698.50;
       238.50  701.25;
       409.50  702.75;
       583.25  703.75;
       758.75  704.25;
       930.00  704.75;
      1104.50  705.50;
      1275.25  706.50;
      1449.50  707.75;
      1620.50  708.50;
      1786.50  707.75;
        83.75  866.25;
       240.75  871.50;
       410.50  874.75;
       582.50  875.75;
       758.50  876.50;
       928.95  877.64;
      1103.25  877.75;
      1274.75  879.00;
      1448.00  880.25;
      1619.00  878.67;
      1780.75  876.75;
        89.50 1031.00;
       245.50 1039.00;
       412.25 1044.50;
       582.00 1047.25;
       758.25 1048.50;
       930.86 1047.65;
      1102.79 1049.78;
      1274.75 1050.50;
      1445.50 1050.25;
      1613.50 1047.50;
      1771.40 1038.60
    ];

%%
    % calibration

    % Obtain the intersection points on the chessboard image.
    % If distorted_points have already been obtained, calibration is not performed again.

    % ****** Don't performed again if distorted_points have already been obtained ******

    % rgbImage = imread('im1.jpg');
    % 
    % % Separate the RGB channels
    % R = rgbImage(:, :, 1);
    % G = rgbImage(:, :, 2);
    % B = rgbImage(:, :, 3);
    % 
    % % Create an RGB value mask
    % redMask = R > 230 & R < 256 & G > 80 & G < 120 & B > 95 & B < 140;
    % greenMask = R > 10 & R < 70 & G > 160 & G < 185 & B > 125 & B < 150;
    % blueMask = R > 0 & R < 40 & G > 80 & G < 110 & B > 160 & B < 205;
    % 
    % % Calculate the Centroid
    % redStats = regionprops(redMask, 'Centroid');
    % redCenter = redStats.Centroid;
    % 
    % greenStats = regionprops(greenMask, 'Centroid');
    % greenCenter = greenStats.Centroid;
    % 
    % blueStats = regionprops(blueMask, 'Centroid');
    % blueCenter = blueStats.Centroid;
    % 
    % % Apply Harris corner detection
    % grayImage = rgb2gray(rgbImage);
    % corners = corner(grayImage, 'Harris', 350);
    % 
    % % Apply DBSCAN clustering
    % epsilon = 8; % Clustering radius
    % minPoints = 3; % Minimum number of points per cluster
    % 
    % labels = dbscan(corners, epsilon, minPoints);
    % uniqueLabels = unique(labels(labels > 0)); 
    % clusterCenters = zeros(numel(uniqueLabels), 2);
    % 
    % for i = 1:numel(uniqueLabels)
    %     clusterCenters(i, :) = mean(corners(labels == uniqueLabels(i), :), 1); 
    % end
    % 
    % %Integrate the origin points and intersection points.
    % 
    % d_min = 50; % minimal distance of every intersection points
    % 
    % RGBcenter = [redCenter;greenCenter;blueCenter];
    % distances = zeros(size(clusterCenters, 1), size(RGBcenter, 1));
    % for i = 1:size(RGBcenter, 1)
    %     distances(:, i) = sqrt((clusterCenters(:, 1) - RGBcenter(i, 1)).^2 + ...
    %                            (clusterCenters(:, 2) - RGBcenter(i, 2)).^2);
    % end
    % 
    % toRemove = any(distances < d_min, 2); 
    % clusterCentersUpdated = clusterCenters(~toRemove, :);
    % clusterCentersFinal = [clusterCentersUpdated; RGBcenter];
    % IntersectionPoints = clusterCentersFinal;
    % 
    % % Sort the intersection points from the top-left to the bottom-right.
    % numRows = 7; 
    % numCols = 11; 
    % rowTolerance = 30; 
    % 
    % sortedPoints = zeros(size(IntersectionPoints)); 
    % rowIndices = zeros(numRows, 1); 
    % [~, sortIdx] = sort(IntersectionPoints(:, 2));
    % sortedByY = IntersectionPoints(sortIdx, :);
    % 
    % rowIndex = 1;
    % rowStart = 1; 
    % for i = 2:size(sortedByY, 1)
    %     if abs(sortedByY(i, 2) - sortedByY(rowStart, 2)) > rowTolerance
    %         rowIndices(rowIndex) = rowStart; 
    %         rowIndex = rowIndex + 1;
    %         rowStart = i;
    %     end
    % end
    % rowIndices(rowIndex) = rowStart; 
    % 
    % currentIndex = 1;
    % for row = 1:numRows
    %     if row < numRows
    %         rowRange = rowIndices(row):(rowIndices(row+1)-1);
    %     else
    %         rowRange = rowIndices(row):size(sortedByY, 1);
    %     end
    % 
    %     currentRowPoints = sortedByY(rowRange, :);
    %     [~, sortIdxX] = sort(currentRowPoints(:, 1));
    %     sortedRowPoints = currentRowPoints(sortIdxX, :);
    %     sortedPoints(currentIndex:currentIndex+numCols-1, :) = sortedRowPoints;
    %     currentIndex = currentIndex + numCols;
    % end
    %     distorted_points = sortedPoints;
    % ****** Don't performed again if distorted_points have already been obtained ******


    % The expect camera calibration points of an ideal image.
    corner_top_left = [80, 10];    
    corner_top_right = [1790, 10]; 
    corner_bottom_left = [80, 1050]; 
    corner_bottom_right = [1790, 1050]; 
    
    num_cols = 11;  
    num_rows = 7;   
    
    dx = (corner_top_right(1) - corner_top_left(1)) / (num_cols - 1);
    dy = (corner_bottom_left(2) - corner_top_left(2)) / (num_rows - 1);
    
    ideal_points = zeros(num_rows * num_cols, 2);
    
    index = 1;  
    for row = 1:num_rows
        for col = 1:num_cols
            x = corner_top_left(1) + (col - 1) * dx;
            y = corner_top_left(2) + (row - 1) * dy;
    
            ideal_points(index, :) = [x, y];
            index = index + 1;
        end
    end
    
    % Calculate the transformation matrix.
    tform = fitgeotrans(distorted_points, ideal_points, 'polynomial',4);
    
    % Obtain the calibrated image based on the correction matrix.
    transimg = imwarp(image, tform);
    [transHeight, transWidth, transChannels] = size(transimg);
    
    % Create a black background image.
    backgroundHeight = 1080;
    backgroundWidth = 1920;
    calibrated_image = zeros(backgroundHeight, backgroundWidth, 3, 'uint8');
    
    startRow = round((backgroundHeight - transHeight) / 2) + 1;
    startCol = round((backgroundWidth - transWidth) / 2) + 1;
    
    % Ensure that the calibrated image does not extend beyond the background.
    if startRow < 1
        trimTop = 1 - startRow;
        transimg = transimg(trimTop+1:end, :, :);
        startRow = 1;
    end
    
    if startCol < 1
        trimLeft = 1 - startCol;
        transimg = transimg(:, trimLeft+1:end, :);
        startCol = 1;
    end
    
    endRow = startRow + size(transimg, 1) - 1;
    endCol = startCol + size(transimg, 2) - 1;
    
    if endRow > backgroundHeight
        trimBottom = endRow - backgroundHeight;
        transimg = transimg(1:end-trimBottom, :, :);
        endRow = backgroundHeight;
    end
    
    if endCol > backgroundWidth
        trimRight = endCol - backgroundWidth;
        transimg = transimg(:, 1:end-trimRight, :);
        endCol = backgroundWidth;
    end
    
    % Place the calibrated image onto a black background.
    calibrated_image(startRow:endRow, startCol:endCol, :) = transimg;
    
    %%
    % Establish a coordinate system based on the given origin points.
    
    % Create a structure to store RGB colors and their corresponding names.
    colorsRGB = struct('Name', {}, 'RGB', []);
    
    colorsRGB(1) = struct('Name', 'red', 'RGB', [240, 110, 130]);
    colorsRGB(2) = struct('Name', 'green', 'RGB', [35, 170, 140]);
    colorsRGB(3) = struct('Name', 'blue', 'RGB', [20, 95, 185]);
    
    % Select the saturation channel, apply Gaussian filtering for denoising.
    sigma = 2;
    calibrated_image = imgaussfilt(calibrated_image, sigma);
    
    % Convert to the HSV color space.
    hsvImg = rgb2hsv(calibrated_image);
    hChannel = hsvImg(:, :, 1);
    SChannel = hsvImg(:, :, 2);
    vChannel = hsvImg(:, :, 3);
    
    % Select the saturation channel, apply Gaussian filtering for denoising.
    sigma = 2;
    smoothedImg = imgaussfilt(SChannel, sigma);
    
    % Apply Hough Circle detection.
    [centersAXIS, radiiAXIS] = imfindcircles(smoothedImg, [13 25], ...
        'ObjectPolarity', 'bright', 'Sensitivity', 0.80);
    
    % Calculate the average RGB of the points and determine its color.
    numCircles = size(centersAXIS, 1);
    RGBaxis = zeros(numCircles, 3);

    [rows, cols, ~] = size(calibrated_image);

    for i = 1:numCircles

        x = centersAXIS(i, 1);
        y = centersAXIS(i, 2);
        r = radiiAXIS(i);

        % use center and radius to create a mask
        [X, Y] = meshgrid(1:cols, 1:rows);
        mask = (X - x).^2 + (Y - y).^2 <= r^2;

        % extract the color within the mask
        redChannel = calibrated_image(:, :, 1);
        greenChannel = calibrated_image(:, :, 2);
        blueChannel = calibrated_image(:, :, 3);

        if any(mask(:))
            meanRed = mean(redChannel(mask));
            meanGreen = mean(greenChannel(mask));
            meanBlue = mean(blueChannel(mask));
            RGBaxis(i, :) = [meanRed, meanGreen, meanBlue];
        else
            RGBaxis(i, :) = [NaN, NaN, NaN];
        end
    end

    % Obtain the color according to the value of RGB.
    structRGBs = reshape([colorsRGB.RGB], 3, []).';
    n = size(RGBaxis, 1);
    Coloraxis = cell(n, 1);
    
    for i = 1:n
        distances = sqrt(sum((structRGBs - RGBaxis(i, :)).^2, 2));
        [~, idx] = min(distances);
        Coloraxis{i} = colorsRGB(idx).Name;
    end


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

    %%
    % Detect the position, color, and size of the cap.
    
    % Create a structure to store cap colors and their corresponding names.
    colors = struct('Name', {}, 'RGB', []);
    colors(1) = struct('Name', 'red', 'RGB', [220, 65, 110]);
    colors(2) = struct('Name', 'green', 'RGB', [5, 145, 130]);
    colors(3) = struct('Name', 'blue', 'RGB', [25, 60, 135]);
    colors(4) = struct('Name', 'yellow', 'RGB', [250, 230, 150]);
    colors(5) = struct('Name', 'Orange', 'RGB', [250, 175, 140]);
    colors(6) = struct('Name', 'Pink', 'RGB', [240, 160, 200]);
    colors(7) = struct('Name', 'Cyan', 'RGB', [10, 180, 235]);
    
    % Apply Hough Circle detection.
    [centersCAP, radiiCAP] = imfindcircles(smoothedImg, [25 75], ...
        'ObjectPolarity', 'bright', 'Sensitivity', 0.70);
   
    % Calculate the average RGB of the caps and determine its color.
    numCircles = size(centersCAP, 1);
    RGBcap = zeros(numCircles, 3);

    [rows, cols, ~] = size(calibrated_image);

    for i = 1:numCircles

        x = centersCAP(i, 1);
        y = centersCAP(i, 2);
        r = radiiCAP(i);

        % use center and radius to create a mask
        [X, Y] = meshgrid(1:cols, 1:rows);
        mask = (X - x).^2 + (Y - y).^2 <= r^2;

        % extract the color within the mask
        redChannel = calibrated_image(:, :, 1);
        greenChannel = calibrated_image(:, :, 2);
        blueChannel = calibrated_image(:, :, 3);

        if any(mask(:))
            meanRed = mean(redChannel(mask));
            meanGreen = mean(greenChannel(mask));
            meanBlue = mean(blueChannel(mask));
            RGBcap(i, :) = [meanRed, meanGreen, meanBlue];
        else
            RGBcap(i, :) = [NaN, NaN, NaN];
        end
    end

    % Obtain the color according to the value of RGB.
    structRGBs = reshape([colors.RGB], 3, []).';
    n = size(RGBcap, 1);
    Colorcap = cell(n, 1);
    
    for i = 1:n
        distances = sqrt(sum((structRGBs - RGBcap(i, :)).^2, 2));
        [~, idx] = min(distances);
        Colorcap{i} = colors(idx).Name;
    end

    if any(centersCAP(:))
        % Calculate the position in the new coordinate system.
        translated_coords = centersCAP - OriginPoint;
        centersNEW = (transformMatrix \ translated_coords')';
        % Obtain the radius in the new coordinate system.
        length_vec_x = norm(vec_x);
        radiiNEW = radiiCAP / length_vec_x;

        % Integrate the results.
        n = size(centersNEW, 1);
        
        obj_def = cell(n+1, 4);
        obj_def{1, 1} = n;
        obj_def{1, 2} = 0;
        obj_def{1, 3} = 0; 
        obj_def{1, 4} = 0;
        
        for i = 1:n
            obj_def{i+1, 1} = Colorcap{i};  % color
            obj_def{i+1, 2} = sprintf('%.2f', centersNEW(i, 1));  % X
            obj_def{i+1, 3} = sprintf('%.2f', centersNEW(i, 2));  % Y
            obj_def{i+1, 4} = sprintf('%.2f', radiiNEW(i));  % radius
        end
    else
        obj_def = cell(1, 4);
        obj_def{1, 1} = n;
        obj_def{1, 2} = 0;
        obj_def{1, 3} = 0; 
        obj_def{1, 4} = 0;
    end
end
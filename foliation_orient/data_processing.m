% Used for formatting data. Gets the skeleton of the lines, finds endpoint
% nodes, and remove small features not worth representing

function [skeleton, endpoints] = data_processing(image_path)
    A = imread(image_path);
    A = im2gray(A);
    A = imcomplement(A);

    A = padarray(A,[1 1],0,'both'); % Add dummy padding. 
    % This allows us to call find neighbors and completely ignore bounds issues

    
    A = bwmorph(A,'diag',Inf);
    skel = bwskel(A);  
    skel = bwmorph(skel, 'thin', Inf); % Second pass to clean up any weird spots

    skeleton = imcomplement(bwareaopen(imcomplement(skel), 100)); % Counts the amount of pixels in the clump, removes if below cutoff. 
    skeleton = bwareaopen(skeleton,200);

    
    endpoints = bwmorph(skeleton, 'endpoints', Inf); % endpoints to initiate DFS from
    [row, col] = find(endpoints == 1); % need to find the positions in i,j from the matrix

    endpoints = [row, col]; % Points to start DFS from
end
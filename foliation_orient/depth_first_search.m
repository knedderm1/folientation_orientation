% Function to Develop Depth First Search 
% Given a current point, traverse the graph, checking the neighbors of the
% given point. If they are a neighbor (grid[i][j] = 1) add them to a list
% of values to check next.

% Count keeps track of how many neighbors we have checked. Every 10
% neighbors, add a vector to vectors from start to end, approximating the
% direction of traversal for that portion. OR if we reach a node that has >
% 1 neighbors (meaning its a junction) add a new vector and restart count
% to 0 for adding the next vector.

% Function recursively calls itself to do the same for each neighbor of the
% current position, but iterating count each time we call
% More in depth explanation: https://www.geeksforgeeks.org/dsa/depth-first-search-or-dfs-for-a-graph/

function [vectors, grid] = depth_first_search(curr, grid, count, vectors, startpoint)
    n = 20; % How many steps we take before adding a new vector, can be tuned for precision with a smaller n

    neighborhood = neighbors(grid, curr(1), curr(2)); % Receive a list of neighbors from the given current position
    neighborhood = neighborhood + curr; 
    % Necessary to convert from something like 1,1 to i-1, j-1
    len = size(neighborhood, 1);

    grid(curr(1), curr(2)) = 0; % Erase the current value in the matrix, so the next pixel doesn't try to find it as a neighbor
    % This is also why any node with 2+ neighbors is
    % considered a junction, rather than 3+
    
    if (len == 2 || count >= n) % Meaning length = 1 or we've reached n steps
        vectors{end+1} = [curr(1) - startpoint(1) curr(2) - startpoint(2)]; % Add the newest vector as Δx, Δy
        count = 0;
        startpoint = curr;
    end

    if len == 0 % We reached a dead end.
        vectors{end+1} = curr - startpoint;
        return
    end
    
    len = size(neighborhood, 1); % Check number of rows
    for i = 1:len
        
        if (grid(neighborhood(i, 1), neighborhood(i, 2)) == 1)         
            [vectors, grid] = depth_first_search([neighborhood(i,1) neighborhood(i, 2)], ...
                grid, count+1, vectors, startpoint); 
        end
    end
end
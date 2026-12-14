import data_processing.*;
import vector_addition.*;
import depth_first_search.*;
import neighbors.*;
import add_compass_ring.*;
import labels.*;

% Main File to Run Program from,
% Initiating the Data Cleanup, DFS, Vector_Addition, and Display
clear var
close all

entries = readtable("Trace_Orientation.csv");

% SPATIAL PLOT 2D OF ROSE DIAGRAMS ON SURFACE
% Double check all orientation adjustments


roses = cell(height(entries), 1); % Store the vector set for each completed rose

for k=1:height(entries)
    if (k == 4 || k==6) % These entries are missing a scan. Skip them
        continue
    end

    id = entries.Shale_ID(k); 
    filename = "images/" + id{1} + "-trace.tif";  % only valid if the files are named like this
    
    [skeleton, endpoints] = data_processing(filename);

    figure
    imshow(skeleton);
    offset = entries.offset(k);
    north_offset = (360 - entries.north_offset(k))*pi/180;
    

    title(k + "-offset: " + offset);

    vectors = {}; % Empty cell array
    for v = 1:length(endpoints)
        i = endpoints(v, 1);
        j = endpoints(v, 2);
    
        if (skeleton(i, j) == 1) % Check to make sure an endpoint hasnt been visited already
            % Initiate DFS on it otherwise
            [vectors, skeleton] = depth_first_search([i j], skeleton, 0, vectors, [i j]);
        end
    end
    
    % Sum the vectors to determine general direction, and sum data in each
    % direction. Returns data in polar and cartesian vectors
    [total_vector, binEdges, magnitude, cart, mag_max] = vector_addition(vectors, offset, north_offset);
    

    figure 
    subplot(1,3,1) % All directions plotted with magnitude (wt avg)
    polarhistogram('BinEdges', binEdges, 'BinCounts', magnitude);

    % Workaround to correctly relabel the degree ticks on the histogram
    thetaticks(0:90:359)
    [r, l] = labels(entries.Strike(k)); % Correctly determine which direction 
    % the left and right sides of the circle point based on strike
    thetaticklabels({r,'Up', l, 'Down'})

    subplot(1,3,2) % Plot with the principle direction after adding all vectors
    polarhistogram(mod(atan(total_vector(1)/total_vector(2)), 2*pi),360);
    thetaticks(0:90:359)
    thetaticklabels({r,'Up', l, 'Down'})
    
    % Plot the magnitude of the principle direction. A larger magnitude
    % generally indicates more certainty
    mag = sqrt(total_vector(1)^2 + total_vector(2)^2);
    VARIABLE = strcat("Plot ", int2str(k));
    VARIABLE = strcat(VARIABLE, " with mag: ");
   
    title(VARIABLE + mag/10000);

    % 3D plot similar to plot 1. Must use cartesian to plot in this 3D
    subplot(1,3,3)
    plot3(cart(:,:,1), cart(:,:,2), cart(:,:,3), LineWidth=1, color='b');
    hold on
    
    R = mag_max;
    add_compass_ring(R);
    % draw a compass ring on the 3D visual to get spatial direction of plot
    
    axis equal % Needed to visualize compass directions
    set(gca, 'XTick', [], 'YTick', [], "ZTick", []);     % remove numeric XYZ ticks
    zlabel('Up')
    hold off 

    cart(:, :, 1) = 10*cart(:, :, 1)/mag_max + entries.E(k);
    cart(:, :, 2) = 10*cart(:, :, 2)/mag_max + entries.N(k); 
    cart(:, :, 3) = 10*cart(:, :, 3)/mag_max + 10;
    % Add lat/long to the data to plot vectors in right spot for 3D
    % Reduce the scale of vectors with 10*mag_max
    % Add elevation so the roses arent burried
    roses{k} = cart;
    % Store for final cartesian geoplot
end

spatial_plot(roses, height(entries), entries.E(1), entries.N(1));

%g = geoglobe(uifigure);
% geoplot(lat, lon, '-o');
% geobasemap satellite

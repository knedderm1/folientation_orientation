% This function adds the vectors given by the DFS


function [sum_vector, binEdges, magnitude, cart, max_mag] = vector_addition(vectors, offset, p)
    X = 0; Y = 0; % Keep track of total sum vector

    binCount = 360; % Create a bin for each degree over unit circle
    binEdges = linspace(0, 2*pi, binCount+1);
    magnitude = zeros(binCount, 1); % Store the magnitude of each vector, 
    % use as a weighted avg for plot

    
    len = length(vectors);

    cart = zeros(2, 360,3);
    
    max_mag = 1; % Keep track of largest magnitude for plotting bounds
    for i = 1:len
        pair = vectors{i};
        mag = sqrt(pair(1)^2 + pair(2)^2);
        % Determine magnitude of given vector
        
        pair(1) = -pair(1); 
        % Our vertical values are the opposite of what they should be, 
        % since matlab rows increase downwards

        % Take arc tan to get theta, and then divide by pi.
        % Remainder removes extra rotations, and puts all
        % values on right half of circle
        theta = atan2(pair(1),pair(2))-offset*pi/180;
        theta = mod(theta, pi);

        deg = round(theta/(2*pi/binCount)); 
        deg2 = mod(deg+180,360);
        % converting radians to degrees places the value in the correct bin on the histogram 
        % We also add it to the corresponding bin in the opposite
        % direction. since it could go either way and is visually easier to
        % read
        
        magnitude(deg+1) = magnitude(deg+1)+mag; % add the magnitude 
        magnitude(deg2+1) = magnitude(deg2+1)+mag;
        % (which is weighted avg of this vector to the correct bin.)
        
        X = X + mag*cos(2*theta);        
        Y = Y + mag*sin(2*theta); 
        % We double these components so vectors mirrored across axis are
        % treated the same. 10 and 190 are the same line, so 2*10 + 190*2 =
        % 20, 380 which are both 20. We sum x and y components of each
       
        max_mag = max(max_mag, magnitude(deg+1));
    end
    
    phi = mod(0.5*atan2(Y, X), pi);        
    % Take inverse to get our summed theta, 
    % but mutiply by .5 to account for the 2theta doubling

    mag = sqrt(X^2+Y^2);

    sum_vector = mag * [sin(phi), cos(phi)]; % [up, right]
    % cos(phi) and sin(phi) are in the right direction but lack magnitude
    % multiply by magnitude to get the original vector
    
    for j = 1:360
        theta = j*pi/180;
        r = magnitude(j);
        
        cart(2, j, 1) = r*cos(theta) * cos(p); % Current X coord 
        cart(2, j, 2) = r*cos(theta) * sin(p);
        % rotate whatever the x_coord was about the Y-axis by p
        % y = x*tan(p) = x*(y/x)
        cart(2, j, 3) = r*sin(theta); 
        % Our y in the rose diagram is the vertical, so its actually z in 3D 
        
    end
    
end
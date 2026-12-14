% Function to spatially plot the rose diagrams
function [] = spatial_plot(roses, size, easting, northing)
    sourceCRS = projcrs(32610); % 10N UTM zone
    g = geoglobe(uifigure); 
    hold(g, 'on');
    
    allLat = [];  allLon = [];
    for i = 1:size
        cart = roses{i};
        if isempty(cart)
            continue
        end
        Easting = squeeze(cart(:, :, 1));
        Northing = squeeze(cart(:, :, 2));
        elev = squeeze(cart(:, :, 3)); 
    
    
        % get each of the pairs change in x,y,z, but flattened into columns in
        % order to work with the conversion to lat/long
        [lat, lon] = projinv(sourceCRS, Easting(:), Northing(:)); 
        lat = reshape(lat, 2, 360);
        lon = reshape(lon, 2, 360);
        
        % convert back to original shape after
        
        latL = [lat; NaN(1,360)];  latL = latL(:);
        lonL = [lon; NaN(1,360)];  lonL = lonL(:);
        hL   = [elev;   NaN(1,360)];  hL   = hL(:);
        % For performance, this stiches all the vectors into one matrix
        % NaN between them prevents them from plotting as one line, but only
        % requires matlab to plot once instead of roughly 1500 times per rose
        
        geoplot3(g, latL, lonL, hL, 'r', 'HeightReference', 'terrain')   
        allLat = [allLat; latL];     % append to the running list
        allLon = [allLon; lonL];
    end
    
    % Set camera above the first lat/long for now
    [lat0, lon0] = projinv(projcrs(32610), easting, northing); 
    campos(g, lat0, lon0, 400)     % camera position: lat, lon, height above (m)
    campitch(g, -45)               % look straight down (-90). -45 for an oblique view
    camheading(g, 0)               % 0 = facing north;
    
    
    s = geoshape(allLat, allLon);    % one feature, NaN-separated parts
    kmlwrite('roses.kml', s, 'Color', 'r', 'LineWidth', 1); % Able to be viewed in ArcGIS
end
function add_compass_ring(R)
    % Draws a compass ring of radius R on the z = 0 plane
    hold on
    for i = 0:30:330 % 30 degree steps
        a = i*pi/180; % to degrees

        % Tick mark
        plot3([R 1.05*R]*sin(a), [R 1.05*R]*cos(a), [0 0], 'k-');
        % Iterate around the circle and plot the labels at their
        % corresponding degrees
        
        lbl = sprintf('%d°', i); % Whatever the current degree is in i.
        
        text(1.15*R*sin(a), 1.15*R*cos(a), 0, lbl, ...
            'HorizontalAlignment', 'center', 'FontSize', 9);
    end
end
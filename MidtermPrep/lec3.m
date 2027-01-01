x = -pi:0.01:pi;

y1 = sin(x);            % black solid
y2 = sin(2*x);          % red dashed
y3 = -sin(x/2);         % blue dotted
y4 = sin(x).*cos(x);    % green dash-dot

figure
plot(x, y1, 'k-',  ...                    % black solid
     x, y2, 'r--', ...                    % red dashed
     x, y3, 'b:',  ...                    % blue dotted
     x, y4, 'g-.')                        % green dash-dot

set(groot, 'defaultLineLineWidth', 2)


xlabel('x')
ylabel('y')
title('Multiple Sine-Based Curves')
legend('sin(x)', 'sin(2x)', '-sin(x/2)', 'sin(x)·cos(x)', 'Location', 'best')
grid on
rng(0)                       % reproducible
data = 400*rand(1000,1);     % 1000 values in [0,400)

% Define 20 equal-width bins across [0,400]
binEdges = linspace(0, 400, 21);   % 21 edges -> 20 bins

figure
histogram(data, 'BinEdges', binEdges, 'FaceColor', [0.6 0.6 0.8], 'EdgeColor', 'k')
hold on

meanValue = mean(data);
xl = xline(meanValue, '--r', 'Mean', 'LabelHorizontalAlignment', 'left', 'LineWidth', 1.5);
xl.LabelVerticalAlignment = 'middle';

xlabel('Value')
ylabel('Frequency')
title('Histogram of Random Data')
grid on
hold off





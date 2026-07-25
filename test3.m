x = [1:2:20];

y = 1./x;

plot(x, y, '*', 'Color', 'b', 'LineStyle', '--', 'MarkerFaceColor', 'b');

grid on;

line([x(1),x(end)], [y(5),y(5)], 'Color', 'r', 'LineStyle', '-');

xlim([x(1)-1, x(end)+1]);
ylim([y(1)-1, y(end)+1]);

xlabel('X');
ylabel('Y = 1/x');

legend('Absolute', 'Location', 'southeast');
title('X against Y');


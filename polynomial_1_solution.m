% Function: F(x) = 2x^2 + x - 3


x = [1:10];

y1 = 2*(x.^2) + x - 3;

ydifference1 = y1(2) - y1(1);
ydifference2 = y1(3) - y1(2);

if ydifference1 == ydifference2
  ydiff = ydifference1;
else
  ydiff = 25;
end

display(ydiff);

subplot(2,1,1);

plot(x,y1, 'r--o', 'MarkerFaceColor', 'r');

grid on;

xlim([x(1)-1, x(end)+1]);
ylim([y1(1)-ydiff, y1(end)+ydiff]);

xlabel('x');
ylabel('f(x)');

legend('Function(y)', 'Location', 'southeast');
title('Graph of Polynomial function 1');


% Function: F(x) = x^2 - 3x + 2

y2 = x*2 - 3*x + 2;

subplot(2,1,2);

bar(x,y2, 'FaceColor', 'g');

grid on;

xlim([x(1)-1, x(end)+1]);
ylim([0, y2(end)+y2(1)]);

xlabel('x');
ylabel('f(x)');

legend('Function(y)', 'Location', 'southeast');
title('Graph of Polynomial function 2');

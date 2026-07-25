x = 0:0.1:20;
y = exp(-x/10).*sin(x);
plot(x,y,'b-');
grid on;
xlabel('x');
ylabel('y');
title('A simple plot');

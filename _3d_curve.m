c = 5;

t = [1:pi:(10*pi)];

x = sin(t./(2*c)).*cos(t);
y = sin(t./(2*c)).*sin(t);
z = cos(t./(2*c));

plot3(x,y,z, 'r:');
grid on;
xlabel('x');
ylabel('y');
zlabel('z');

title('3d Graph Model');

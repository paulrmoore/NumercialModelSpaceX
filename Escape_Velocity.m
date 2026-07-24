clear;
close all;
x = [160:100:1000];
Re = 6400;
m = 5.98e24;
G = 6.673e-14;
V = [sqrt((G * m)./(Re + x))];
plot(x, V)
title('Orbital Velocity vs Altitude');
xlabel('Altitude(km)');
ylabel('Orbital Velocity(m/s)');
%SpaceX Mission 
clear;
close all;
%Constants
To = 298; %temp in kelvin
Po = 101325; % pressure in Pa
R = 287; %gas constant
rho0 = Po / (R * To); 
g_0 = -9.8; %m/s^2
R_0 = 6400000; %meters
Cd = 1.2; %constant for now
diameter = 1.676; %m
area = (diameter)^2 * pi()/4; %m
mass_r = 38555; %kg
mass_pay = 180; %kg
st1_thrust = 454000; %N
st1_burn = 169 ; %seconds
st2_thrust = 31000; %N
st2_burn = 378 ; %seconds
B = 6.5e-3;
vwind=600 * 0.44704; %m/s
m_dot1=-140; %kg/s
m_dot2=-9; %kg/s

%initial variables
t(1)= 0;
theta(1) = 0;
v(1) = 0;
vx(1)=0;
vz(1)=0;
x(1)=0;
z(1) = 0;
rho(1) = rho0 * (1 - (B * z(1))/To) ^ 4.253;
m(1) = 38555;
m(2) = (2/8) * m(1);
a(1) = st1_thrust/m(1)+ g_0;
g(1) = g_0;


dt=.01;
i=1;

while(t(i)< st1_burn)
    i=i+1;
    theta(i)=theta(i-1);
    t(i)=t(i-1)+dt;
    v(i)=v(i-1)+a(i-1)*dt;
    vx(i)=v(i)*sin(theta(i));
    vz(i)=v(i);
    x(i)=x(i-1);
    z(i)=z(i-1)+v(i-1)*dt;
    rho(i) = get_rho(z(i));
    m(i)=m(i-1)+m_dot1*dt;
    g(i) = g_0 *(R_0/(R_0 + z(i)))^2;
    a(i)=st1_thrust/m(i)+g(i)-(Cd*rho(i)*area*v(i)^2)/(2*m(i)); 
end

m(i)=m(i)-10000;


while(t(i)< (st1_burn + st2_burn))
    i=i+1;
%     v(i)=v(i-1)+a(i-1)*dt;
%     vz(i)=vz(i-1)+v(i)*cos(theta(i-1))+g(i-1)*dt;
%     vx(i)=vx(i-1)+v(i)*sin(theta(i-1));
    vz(i)=vz(i-1)+g(i-1)*dt+a(i-1)*cos(theta(i-1))*dt;
    vx(i)=vx(i-1)+a(i-1)*sin(theta(i-1))*dt;
    theta(i)=atan((vx(i)+vwind)/vz(i));
    t(i)=t(i-1)+dt;
    v(i)=sqrt(vx(i)^2+vz(i)^2);
    x(i)=x(i-1)+vx(i-1)*dt;
    z(i)=z(i-1)+vz(i-1)*dt;
    rho(i) = .0001;
    m(i)=m(i-1)+m_dot2*dt;
    g(i) = g_0 *(R_0/(R_0 + z(i)))^2;
    a(i)=st2_thrust/m(i)-(Cd*rho(i)*area*v(i)^2)/(2*m(i)); 
end

figure();
subplot(3,2,1);
plot(t,z)
title('Time vs Position');
xlabel('Time seconds');


subplot(3,2,2);
plot(t,v)
title('Time vs Velocity');
xlabel('Time seconds');


subplot(3,2,3);
plot(t,a)
title('Time vs Acceleration');
xlabel('Time seconds');

subplot(3,2,4);
plot(t,theta)
title('Time vs Theta');
xlabel('Time seconds');

subplot(3,2,5);
plot(t,vz)
title('Time vs Vz');
xlabel('Time seconds');

subplot(3,2,6);
plot(t,vx)
title('Time vs Vx');
xlabel('Time seconds');

figure();
plot(t,m)
title('Time vs Mass');
xlabel('Time seconds');
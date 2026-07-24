%SpaceX Mission 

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
vwind=8 * 0.44704; %m/s
m_dot=-140; %kg/s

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
m(2) = (5/8) * m(1);
a(1) = st1_thrust/m(1)+ g_0;
g(1) = g_0;


dt=.1;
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
    rho(i)=rho0*(1-(B*z(i))/To)^4.253;
    m(i)=m(i-1)+m_dot*dt;
    g(i) = g(i-1) *(R_0/(R_0 + z(i)))^2;
    a(i)=st1_thrust/m(i)+g(i)-(Cd*rho(1)*area*v(i)^2)/(2*m(i)); 
    if z(i) > 20000
    rho(i) = rho(i-1) * exp(g_0*(z(i)-(z(i-1)))/(R*To));
    end
end

subplot(1,4,1);
plot(t,z)
title('Time vs Position');
xlabel('Time seconds');

subplot(1,4,2);
plot(t,v)
title('Time vs Velocity');
xlabel('Time seconds');

subplot(1,4,3);
plot(t,a)
title('Time vs Acceleration');
xlabel('Time seconds');

subplot(1,4,4);
plot(t,theta)
title('Time vs Theta');
xlabel('Time seconds');
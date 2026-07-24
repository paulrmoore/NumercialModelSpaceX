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
vwind=8*0.44704;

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
m(2) = (1/4) * m(1);
a(1) = st1_thrust/m(1)+ g_0;
g(1) = g_0;


dt=0.1;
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
    g(i) = g(i-1) *(R_0/(R_0 + z(i)))^2;
    a(i)=st1_thrust/m(1)+g(i)-(Cd*rho(1)*area*v(i)^2)/(2*m(1)); 
    if z(i) > 20000
    rho(i) = rho(i-1) * exp(g_0*(z(i)-(z(i-1)))/(R*To));
    end
end

while(t(i)< (st1_burn + st2_burn))
    i=i+1;
    theta(i)=atan(vwind/vz(i-1));
    t(i)=t(i-1)+dt;
    v(i)=v(i-1)+a(i-1)*dt;
    vx(i)=v(i)*sin(theta(i));
    vz(i)=v(i)*cos(theta(i))+g(i)*dt;
    v(i)=sqrt(vx(i)^2+vz(i)^2);
    x(i)=x(i-1)+vx(i-1)*dt;
    z(i)=z(i-1)+v(i-1)*dt;
    rho(i) = .0001;
    g(i) = g(i-1) *(R_0/(R_0 + z(i)))^2;
    a(i)=st2_thrust/m(i)+g(i)-(Cd*rho(i)*area*v(i)^2)/(2*m(i)); 
end

     



plot(t,theta);



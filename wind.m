%initialize constants
clear; 
clc; 
clf; 
close all;
B=6.5e-3;
T0=298;
P0=101325;
R=287;
rho0=P0/(R*T0);
g=-9.8;
mf=14.0;
A=0.015328;
tb=2.0;
m_dot=-1.4/tb;
Cd=0.6;
vwind=8*0.44704;

T=2850/tb;

t(1)=0;
theta(1)=5*(2*pi)/360;
v(1)=0;
vx(1)=0;
vz(1)=0;
x(1)=0;
z(1)=0;
rho(1)=rho0*(1-(B*z(1))/T0)^4.253;
m(1)=15.4;
a(1)=T/m(1);
dt=0.01;
i=1;

while(v(i)<25)
    i=i+1;
    theta(i)=theta(i-1);
    t(i)=t(i-1)+dt;
    v(i)=v(i-1)+a(i-1)*dt;
    vx(i)=v(i)*sin(theta(i));
    vz(i)=v(i)*cos(theta(i))+g*dt;
    v(i)=sqrt(vx(i)^2+vz(i)^2);
    x(i)=x(i-1)+vx(i-1)*dt;
    z(i)=z(i-1)+vz(i-1)*dt;
    rho(i)=rho0*(1-(B*z(i))/T0)^4.253;
    m(i)=m(i-1)+m_dot*dt;
    a(i)=T/m(i)+g-(Cd*rho(i)*A*v(i)^2)/(2*m(i)); 
end

while(t(i)<2)
        i=i+1;
    theta(i)=atan(vwind/vz(i-1));
    t(i)=t(i-1)+dt;
    v(i)=v(i-1)+a(i-1)*dt;
    vx(i)=v(i)*sin(theta(i));
    vz(i)=v(i)*cos(theta(i))+g*dt;
    v(i)=sqrt(vx(i)^2+vz(i)^2);
    x(i)=x(i-1)+vx(i-1)*dt;
    z(i)=z(i-1)+vz(i-1)*dt;
    rho(i)=rho0*(1-(B*z(i))/T0)^4.253;
    m(i)=m(i-1)+m_dot*dt;
    a(i)=T/m(i)+g-(Cd*rho(i)*A*v(i)^2)/(2*m(i)); 
end

while(vz(i)>0)
    i=i+1;
    theta(i)=atan(vwind/vz(i-1));
    t(i)=t(i-1)+dt;
    v(i)=v(i-1)+a(i-1)*dt;
    vx(i)=v(i)*sin(theta(i));
    vz(i)=v(i)*cos(theta(i))+g*dt;
    v(i)=sqrt(vx(i)^2+vz(i)^2);
    x(i)=x(i-1)+vx(i-1)*dt;
    z(i)=z(i-1)+vz(i-1)*dt;
    rho(i)=rho0*(1-(B*z(i))/T0)^4.253;
    m(i)=m(i-1)+m_dot*dt;
    a(i)=-(Cd*rho(i)*A*v(i)^2)/(2*mf); 
end

plot(t,a);
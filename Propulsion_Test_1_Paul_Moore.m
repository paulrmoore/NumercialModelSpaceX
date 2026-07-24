Alt_Den = [20 25 30 35 40 45 50 60 70 80];
Den = [.0881 .0395 .0180 .0082 .0039 .0019 .0010 .0003 .00007 .00002];
Sound_Speed = [295 298.5 301.8 308.6 317.6 326.3 329.8 314 295.6 274];

B = 6.5e-3;
m_initial = 3600; %kilograms
m_final = 1200; %kilograms
massburn = 80; %seconds
m_dot = (m_initial - m_final)/massburn; %mass flux
g_0 = -9.8; %m/s^2
R_0 = 6400; %kilometers
Thrust = 74000; %Newtons
gamma = 1.2;
R = 287;
drag_area = 1.8385; %m^2
Cd = 1.2; %constant for now



v(1)=0; %m/s
z(1)=20; %kilometers
g(1) = g_0 *(R_0/(R_0 + z(1))); %gravity
t(1) = 0;
m(1) = 3600; %kilograms
a(1) = Thrust/m(1)-g(1); %initial accelration
ss(1)=5*10.^-05*20.^4-.0105*20.^3*-.7202*20.^2 - 18.775 * 20 + 459.28; %sound speed equation as function of alt found using excel
den(1) = .0881; %density equation found using excel
ss(1) = polyval (coefficients_temp, z(1)); %sound speed at 20
T(1) = (ss(1)^2)/(gamma*R);

dt = .1;
i=1;

for i=1
    i = i + 1;
    while (t(i) < 80)
    t(i)=t(i-1)+dt;
    v(i)=v(i-1)+a(i-1)*dt;
    z(i)=z(i-1)+v(i-1)*dt;
    g(i) = g(i-1) *(R_0/(R_0 + z(i)));
    den(i) = 1.1543*exp(-.139*z(i));
    ss(i)=5*10.^-5*z(i).^4-.0105*z(i).^3*-.7202*z(i).^2 - 18.775 * z(i) + 459.28;
    T(i) = (ss(i)^2)/(gamma*R);
    m(i)=m(i-1)+m_dot*dt;
    a(i)=Thrust/m(i)-g(i)-(Cd*den(i)*drag_area*v(i)^2)/(2*m(i));
    end

while(v(i)>0)
    t(i)=t(i-1)+dt;
    v(i)=v(i-1)+a(i-1)*dt;
    z(i)=z(i-1)+v(i-1)*dt;
    g(i) = g(i-1) *(R_0/(R_0 + z(i)));
    den(i) = 1.1543*exp(-.139*z(i));
    ss(i)=5*10.^(-5)*z(i).^4-.0105*z(i).^3*-.7202*z(i).^2 - 18.775 * z(i) + 459.28;
    T(i) = (ss(i)^2)/(gamma*R);
    a(i)=g(i)+(Cd*den(i)*drag_area*v(i)^2)/(2*m_final);
end
end
    
plot(z,t)






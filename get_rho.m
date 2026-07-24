function [ rho ] = get_rho( z )

rho_20k = 0.0881;
rho0 = 1.2;
R = 287; %gas constant
g_0 = -9.8; %m/s^2
B = 6.5e-3;
To = 298; %temp in kelvin

if z < 20000
    rho=rho0.*(1-(B*z)./To).^4.253;
else
    rho = rho_20k * exp(g_0.*(z-(20E3))./(R*To));
end


end


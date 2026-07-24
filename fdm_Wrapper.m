% 1D finite difference method for transient heat transfer with generation
% 2009 Greg Walker, Vanderbilt University
clc
clear all


% simulation parameters
N = 11;     % number of nodes (includes boundaries)
dt = .02;   % time step (s)
w = 1;      % w=1 implicit; w=0 explicit
t_tot = .4;  % simulation time (s)

% material and geometry
k = 237;       % conductivity (W/m K)
rho = 2700;    % density (kg/m^3)
cp = 900;      % specific heat (J/kg K)
qgen = 1;      % generation rate (W/m^3)
L = 0.01;      % length of domain (m)

alpha = k / ( rho * cp ); %Thermal diffusivity
Fo_end = alpha * t_tot / (L^2) %Fo number (non-discrete)

% boundary conditions
% possible values are "temp", "flux", or "conv"
% Only those values that are needed are used
bounda = 'temp';
boundb = 'temp';
T_1 = 1;      % specified temp (Delta K - relative to intial condition)
T_2 = 0;      % specified temp (Delta K - relative to intial condition)
q_1 = 0;      % specified flux (W/m^2)
q_2 = 0;      % specified flux (W/m^2)
h_1 = 100;      % heat transfer coefficient (W/m^2 K)
h_2 = 100;      % heat transfer coefficient (W/m^2 K)
T_amb_1 = 250;  % ambient temperature (Delta K)
T_amb_2 = 250;  % ambient temperature (Delta K)

% Actually do the finite difference calculation
fdm

% output

%Plot Temperature Profile vs. Position
figure(1); plot(x,T)
ylabel('Change in Temperature (delta K)')
xlabel('Position (m)')
hold on
%Plot Heat Flux as a Function of Position
figure(2); plot(x(1:N-1)+dx/2.0,q(1:N-1))
ylabel('Heat Flux (W/m^2)')
xlabel('Position (m)')


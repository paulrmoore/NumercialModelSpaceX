mass = [9000:200:12000];
for mm = 1:length(mass)
    drop = mass(mm);
    SpaceXtheta;
    vxmax(mm) = max(vx);
    
end

plot(mass, vxmax,'k')
title('Vx(max) vs Mass Drop');
xlabel('Mass Drop (kg)');
ylabel('Vx(max)(m/s)');
angle = [.08:.01:.60];
for mm = 1:length(angle)
    theta = angle(mm);
    SpaceXtheta;
    zmax(mm) = max(z);
    
end
angle=angle.*180./pi;
plot(angle, zmax,'k')
title('z(max) vs Launch Angle');
xlabel('Launch Angle(Degrees)');
ylabel('z(max)(m)');
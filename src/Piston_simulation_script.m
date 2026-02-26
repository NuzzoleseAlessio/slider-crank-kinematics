clc;
clear;
close all;

%% Data input
disp("--- Engine Data Entry ---")

L1 = input("Crank length L1 [m]: ");
L2 = input("Connecting rod length L2 [m]: ");

if L2 <= L1
    error("KINEMATIC ERROR: Connecting rod length (L2) must be strictly greater than crank length (L1).");
end

RPM = input("Revolution per minute [RPM]: ");

%% Calculations
lambda = L1 / L2; 
w = RPM * (2*pi) / 60;

alpha = linspace(0, 4*pi, 1000);
t = alpha / w;

xC = L1 * cos(alpha) + L2 * sqrt(1 - (lambda * sin(alpha)).^2);

root_term = sqrt(1 - (lambda * sin(alpha)).^2);
fraction_term = (lambda * cos(alpha)) ./ root_term;

vC = -w * L1 * sin(alpha) .* (1 + fraction_term);

aC = -w^2 * L1 .* ...
    (cos(alpha) + ...
    ( lambda .* cos(2.*alpha) + lambda.^3 .* sin(alpha).^4 ) ...
    ./ (1 - lambda.^2 .* sin(alpha).^2).^(3/2));

alpha_deg = rad2deg(alpha);

disp("Calculations completed successfully.")

% 

fig = figure('Name','Slider-Crank Simulator','NumberTitle','off');

tiledlayout(2,2)

%% POSITION
ax1 = nexttile;
plot(alpha_deg,xC,'LineWidth',2)
grid on
title('Position')
xlabel('\alpha [deg]')
ylabel('x_C [m]')
xlim([0 720])
hold on
h_pos = plot(alpha_deg(1),xC(1),'ko','MarkerFaceColor','k','MarkerSize',6);

%% VELOCITY
ax2 = nexttile;
plot(alpha_deg,vC,'LineWidth',2)
grid on
title('Velocity')
xlabel('\alpha [deg]')
ylabel('v_C [m/s]')
xlim([0 720])
hold on
h_vel = plot(alpha_deg(1),vC(1),'ko','MarkerFaceColor','k','MarkerSize',6);

%% ACCELERATION
ax3 = nexttile;
plot(alpha_deg,aC,'LineWidth',2)
grid on
title('Acceleration')
xlabel('\alpha [deg]')
ylabel('a_C [m/s^2]')
xlim([0 720])
hold on
h_acc = plot(alpha_deg(1),aC(1),'ko','MarkerFaceColor','k','MarkerSize',6);

%% ANIMATION PANEL
ax4 = nexttile;
hold on
grid on
axis equal
title('Mechanism Animation')

xlim([-L2  L2+L1])
ylim([-L1  L1])

h_crank = plot([0 0],[0 0],'LineWidth',4);
h_rod   = plot([0 0],[0 0],'LineWidth',4);

plot(0,0,'ko','MarkerFaceColor','k')

%% dashboard boxes

% Larghezza e altezza dei box
w = 0.25; 
h = 0.05;



% Box posizione (a sinistra in basso)
box_pos = annotation('textbox',[0.345 0.925 w h], ...
    'String','x = 0.0000 m', ...
    'FitBoxToText','on', ...
    'BackgroundColor','w', ...
    'FontWeight','bold');

% Box velocità (al centro in basso)
box_vel = annotation('textbox',[0.8 0.925 w h], ...
    'String','v = 0.0000 m/s', ...
    'FitBoxToText','on', ...
    'BackgroundColor','w', ...
    'FontWeight','bold');

% Box accelerazione (a destra in basso)
box_acc = annotation('textbox',[0.345 0.455 w h], ...
    'String','a = 0.0000 m/s^2', ...
    'FitBoxToText','on', ...
    'BackgroundColor','w', ...
    'FontWeight','bold');

dt = 1/w * (alpha(2)-alpha(1));
i = 1;

while ishandle(fig)

    A = [L1*cos(alpha(i)), L1*sin(alpha(i))];
    C = [xC(i), 0];

    set(h_crank,'XData',[0 A(1)],'YData',[0 A(2)]);
    set(h_rod,'XData',[A(1) C(1)],'YData',[A(2) 0]);

    set(h_pos,'XData',alpha_deg(i),'YData',xC(i));
    set(h_vel,'XData',alpha_deg(i),'YData',vC(i));
    set(h_acc,'XData',alpha_deg(i),'YData',aC(i));

    %% dashboard update
    set(box_pos,'String',sprintf('x = %.4f m', xC(i)));
    set(box_vel,'String',sprintf('v = %.4f m/s', vC(i)));
    set(box_acc,'String',sprintf('a = %.4f m/s^2', aC(i)));

    drawnow limitrate
    pause(dt)

    i = i + 1;
    if i > length(alpha)
        i = 1;
    end
end
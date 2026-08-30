clc;
clear all;

%h  = 0.1
h = 0.1;
t(1) = 0;
y(1) = 1;

% geting y1,y2,y3 by rk4
for i = 1:3
    t(i+1) = t(i) + h;
    k1 = -y(i) + exp(t(i));
    k2 = -(y(i) + 0.5*h*k1) + exp(t(i) + 0.5*h);
    k3 = -(y(i) + 0.5*h*k2) + exp(t(i) + 0.5*h);
    k4 = -(y(i) + h*k3) + exp(t(i) + h);
    y(i+1) = y(i) + (h/6)*(k1 + 2*k2 + 2*k3 + k4);
end

% no. of steps for h=0.1 is 10 steps (0..10 => 11 points)
for i = 4:10
    t(i+1) = t(i) + h;
    f1 = -y(i)   + exp(t(i));
    f2 = -y(i-1) + exp(t(i-1));
    f3 = -y(i-2) + exp(t(i-2));
    f4 = -y(i-3) + exp(t(i-3));
    y(i+1) = y(i) + (h/24)*(55*f1 - 59*f2 + 37*f3 - 9*f4);%AB4 formula
end

% print results for h=0.1
disp('Results for h = 0.1')
disp(' t        y_AB4 ');
for i = 1:length(t)
    fprintf('%5.2f   %12.8f  \n', t(i), y(i));
end

% Second: h = 0.2
h = 0.2;
t2(1) = 0;
y2(1) = 1;

% getting values by RK4
for i = 1:3
    t2(i+1) = t2(i) + h;
    k1 = -y2(i) + exp(t2(i));
    k2 = -(y2(i) + 0.5*h*k1) + exp(t2(i) + 0.5*h);
    k3 = -(y2(i) + 0.5*h*k2) + exp(t2(i) + 0.5*h);
    k4 = -(y2(i) + h*k3) + exp(t2(i) + h);
    y2(i+1) = y2(i) + (h/6)*(k1 + 2*k2 + 2*k3 + k4);
end

% i=4 to final step (for h=0.2 5 steps: 0..5)
for i = 4:5
    t2(i+1) = t2(i) + h;
    f1 = -y2(i)   + exp(t2(i));
    f2 = -y2(i-1) + exp(t2(i-1));
    f3 = -y2(i-2) + exp(t2(i-2));
    f4 = -y2(i-3) + exp(t2(i-3));
    y2(i+1) = y2(i) + (h/24)*(55*f1 - 59*f2 + 37*f3 - 9*f4); %AB4 formula
end

% results for h=0.2
disp(' ')
disp('Results for h = 0.2')
disp('   t        y_AB4');
for i = 1:length(t2)
    fprintf('%5.2f   %12.8f   \n', t2(i), y2(i));
end

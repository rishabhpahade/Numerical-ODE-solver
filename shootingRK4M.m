clc;
clear all;

% Step size and range
h = 0.01;
L = 2;              % limit of x
N = L / h;

% Initial guesses (slope (Psi'(0)))
s1 = -0.5;
s2 = -1.5;

function yL = integrate(s, h, N)
    y1 = 1;      % Psi(0)
    y2 = s;      % Psi'(0)
    
    for i = 1:N
        k1_1 = y2;
        k1_2 = sinh(y1);
        
        k2_1 = y2 + 0.5*h*k1_2;
        k2_2 = sinh(y1 + 0.5*h*k1_1);
        
        k3_1 = y2 + 0.5*h*k2_2;
        k3_2 = sinh(y1 + 0.5*h*k2_1);
        
        k4_1 = y2 + h*k3_2;
        k4_2 = sinh(y1 + h*k3_1);
        
        y1 = y1 + (h/6)*(k1_1 + 2*k2_1 + 2*k3_1 + k4_1);
        y2 = y2 + (h/6)*(k1_2 + 2*k2_2 + 2*k3_2 + k4_2);
    end
    yL = y1;   
end

% Shooting method (Secant approach)
f1 = integrate(s1, h, N);
f2 = integrate(s2, h, N);

iter = 0;
while abs(f2) > 1e-6 && iter < 20
    iter = iter + 1;
    
    s3 = s2 - f2 * (s2 - s1) / (f2 - f1);   % Secant formula
    
    s1 = s2;
    f1 = f2;
    s2 = s3;
    f2 = integrate(s2, h, N);
end

fprintf('Converged slope (Psi''(0)) = %.6f\n', s2);
fprintf('Converged in %d iterations\n\n', iter);

x(1) = 0;
psi(1) = 1;
dpsi(1) = s2;

for i = 1:N
    k1_1 = dpsi(i);
    k1_2 = sinh(psi(i));
    
    k2_1 = dpsi(i) + 0.5*h*k1_2;
    k2_2 = sinh(psi(i) + 0.5*h*k1_1);
    
    k3_1 = dpsi(i) + 0.5*h*k2_2;
    k3_2 = sinh(psi(i) + 0.5*h*k2_1);
    
    k4_1 = dpsi(i) + h*k3_2;
    k4_2 = sinh(psi(i) + h*k3_1);
    
    psi(i+1)  = psi(i)  + (h/6)*(k1_1 + 2*k2_1 + 2*k3_1 + k4_1);
    dpsi(i+1) = dpsi(i) + (h/6)*(k1_2 + 2*k2_2 + 2*k3_2 + k4_2);
    x(i+1) = x(i) + h;
end

% results (every 0.5 step)
fprintf('      x           Psi(x)\n');
fprintf('-----------------------------\n');
for i = 1:round(0.5/h):length(x)
    fprintf('  %5.3f       %8.10f\n', x(i), psi(i));
end

fprintf('\nFinal boundary check: Psi(L) = %.6e\n', psi(end));

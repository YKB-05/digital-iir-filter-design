%% Q2(a) - Construct the normalized analog Chebyshev filter
N = 9;
ripple = 0.5;  % Chebyshev ripple factor (epsilon)
k = 0:N-1;
theta = (k + 0.5) * (pi/N);
mu = asinh(1/ripple)/N;
poles_lhp = -sinh(mu)*sin(theta) + 1j*cosh(mu)*cos(theta);

% For odd N the DC gain is one, so D(0) must equal one.
num_a = 1;
den_a = real(poly(poles_lhp));
den_a = den_a / den_a(end);
format long g
disp('Analog denominator in descending powers of s:')
disp(den_a)

%% Q2(b) - Plot the roots of D(s) and D(-s)
roots_rhp = -poles_lhp;
figure;
plot(real(poles_lhp), imag(poles_lhp), 'bx', 'MarkerSize', 9);
hold on;
plot(real(roots_rhp), imag(roots_rhp), 'ro', 'MarkerSize', 7);
axis equal;
grid on;
xlabel('Real part of s');
ylabel('Imaginary part of s');
title('Roots of D(s)D(-s) for N = 9');
legend('Roots of D(s)', 'Roots of D(-s)', 'Location', 'bestoutside');

%% Q2(c) - Apply the bilinear substitution to each pole factor
num_z = num_a / den_a(1);
den_z = 1;
for p = poles_lhp
    num_z = conv(num_z, [1, 1]);
    den_z = conv(den_z, [1-p, -(1+p)]);
end
den_z = real(den_z);
num_z = num_z / den_z(1);
den_z = den_z / den_z(1);

%% Q2(d) - Repeat the conversion with the Q1 function
[b, a] = bilinear_generic(num_a, den_a);
disp('Digital numerator in ascending powers of z^(-1):')
disp(b)
disp('Digital denominator in ascending powers of z^(-1):')
disp(a)
fprintf('Maximum numerator difference: %.3e\n', max(abs(b-num_z)));
fprintf('Maximum denominator difference: %.3e\n', max(abs(a-den_z)));

%% Q2(e) - Plot both squared magnitude responses
omega = linspace(0, pi, 2001);
q = exp(-1j*omega);
numerator = zeros(size(omega));
denominator = zeros(size(omega));
for k = 0:N
    numerator = numerator + b(k+1)*q.^k;
    denominator = denominator + a(k+1)*q.^k;
end
power_cheb = abs(numerator ./ denominator).^2;
power_butter = 1 ./ (1 + tan(omega/2).^22);

figure;
plot(omega/pi, power_cheb, 'LineWidth', 1.5);
hold on;
plot(omega/pi, power_butter, '--', 'LineWidth', 1.5);
grid on;
xlabel('\omega / \pi');
ylabel('|H(e^{j\omega})|^2');
title('Digital lowpass responses');
legend('Chebyshev, N = 9', 'Butterworth, N = 11');

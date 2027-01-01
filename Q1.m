%% Q1(a) - Construct the analog Butterworth transfer function

% Generate the 2N roots of D(s)D(-s)
N = 11;
k = 0:(2*N - 1);
theta = 2*pi*k / (2*N);
s_all = exp(1j * theta);

% Select the left-half-plane poles
poles_lhp = s_all(real(s_all) < 0);

% Build the numerator and denominator of Ha(s)
num_a = 1;
den_a = real(poly(poles_lhp));

% Display coefficients in descending powers of s
format long g
disp('Numerator coefficients:')
disp(num_a)
disp('Denominator coefficients:')
disp(den_a)

%% Q1(b) - Plot the roots of D(s)D(-s)

% Select the right-half-plane roots
roots_rhp = s_all(real(s_all) > 0);

% Plot both sets in the complex s-plane
figure;
plot(real(poles_lhp), imag(poles_lhp), 'bx', ...
    'MarkerSize', 9, 'LineWidth', 1.5);
hold on;
plot(real(roots_rhp), imag(roots_rhp), 'ro', ...
    'MarkerSize', 7, 'LineWidth', 1.5);

% Label the plot and use equal axis scales
axis equal;
xlim([-1.2 1.2]);
ylim([-1.2 1.2]);
grid on;
xlabel('Real part of s');
ylabel('Imaginary part of s');
title('Roots of D(s)D(-s) for N = 11');
legend('Roots of D(s)', 'Roots of D(-s)', 'Location', 'bestoutside');

%% Q1(c) - Convert Ha(s) to H(z) using the bilinear transformation

% Start with the analog gain
num_z = num_a;
den_z = 1;

% Transform each pole factor and multiply the polynomials
for p = poles_lhp
    num_z = conv(num_z, [1, 1]);
    den_z = conv(den_z, [1 - p, -(1 + p)]);
end

% Remove roundoff
den_z = real(den_z);

% Set the denominator's constant coefficient to one
scale = den_z(1);
num_z = num_z / scale;
den_z = den_z / scale;

% Display coefficients in ascending powers of z^(-1)
disp('H(z) numerator coefficients:')
disp(num_z)
disp('H(z) denominator coefficients:')
disp(den_z)

%% Q1(e) - Generate the digital Butterworth transfer function

% Convert the analog Butterworth coefficients from Q1(a)
[num_z_generic, den_z_generic] = bilinear_generic(num_a, den_a);

% Display coefficients in ascending powers of z^(-1)
disp('Digital numerator coefficients:');
disp(num_z_generic);

disp('Digital denominator coefficients:');
disp(den_z_generic);

% Compare the Q1(c) coefficients with the generic result from Q1(e)
num_diff = max(abs(num_z - num_z_generic));
den_diff = max(abs(den_z - den_z_generic));

fprintf('Maximum numerator difference:   %.3e\n', num_diff);
fprintf('Maximum denominator difference: %.3e\n', den_diff);

%% Q1(f) - Plot the squared magnitude response

% Evaluate at digital frequencies from 0 to pi
omega = linspace(0, pi, 2001);
q = exp(-1j * omega);

% Sum the numerator and denominator terms
numerator = zeros(size(omega));
denominator = zeros(size(omega));

for k = 0:N
    numerator = numerator + num_z_generic(k + 1) * q.^k;
    denominator = denominator + den_z_generic(k + 1) * q.^k;
end

% Divide at each frequency and plot the squared magnitude
H = numerator ./ denominator;

figure;
plot(omega / pi, abs(H).^2, 'LineWidth', 1.5);
grid on;
xlabel('\omega / \pi');
ylabel('|H(e^{j\omega})|^2');
title('11th-Order Digital Butterworth Filter');

%% Q1(d) - Implement the generic bilinear transformation

function [num_z, den_z] = bilinear_generic(num_a, den_a)
% Read the analog degrees from the coefficient vectors
num_degree = numel(num_a) - 1;
den_degree = numel(den_a) - 1;
M = max(num_degree, den_degree);

% Store powers of (1-q) and (1+q), where q = z^(-1)
minus_power = cell(1, M + 1);
plus_power = cell(1, M + 1);
minus_power{1} = 1;
plus_power{1} = 1;

for k = 1:M
    minus_power{k + 1} = conv(minus_power{k}, [1, -1]);
    plus_power{k + 1} = conv(plus_power{k}, [1, 1]);
end

% Align the analog coefficients from s^M down to s^0
num_a = [zeros(1, M - num_degree), num_a(:).'];
den_a = [zeros(1, M - den_degree), den_a(:).'];

% Accumulate the digital coefficients from q^0 to q^M
num_z = zeros(1, M + 1);
den_z = zeros(1, M + 1);

for k = 0:M
    term = conv(minus_power{k + 1}, plus_power{M - k + 1});
    index = M - k + 1;

    num_z = num_z + num_a(index) * term;
    den_z = den_z + den_a(index) * term;
end

% Normalize when the denominator constant is nonzero
scale = den_z(1);
if scale ~= 0
    num_z = num_z / scale;
    den_z = den_z / scale;
end
end
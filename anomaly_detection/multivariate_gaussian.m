% Computes the probability density function of the multivariate gaussian distribution.
function probabilities = multivariate_gaussian(X, mean_values, variances)
    [m, n] = size(X);
    p = zeros(m, 1);
    for i = 1:m
        dif = X(i, :) - mean_values;
        p(i) = exp(-0.5 * dif * inv(variances) * dif');
    endfor
    num = 1 / ((2 * pi) ^ (n / 2) * sqrt(det(variances)));
    probabilities = num * p;
endfunction

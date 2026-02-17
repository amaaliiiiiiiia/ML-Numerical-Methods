% This function estimates the parameters of a Gaussian distribution using the data in X.
function [mean_values, variances] = estimate_gaussian(X)
    [m, n] = size(X)
    mean_values = zeros(1, n)
    variances = zeros(n, n)
    for i = 1:n
        s = 0
        for k = 1:m
            s = s + X(k, i)
        endfor
        mean_values(i) = s / m
    endfor
    dif = X - mean_values
    variances = (dif' * dif) / m
endfunction

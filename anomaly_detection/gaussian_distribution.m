function probability = gaussian_distribution(X, mean_value, variance)
    [m, n] = size(X)
    num = ((2 * pi) ^ (n / 2)) * sqrt(det(variance))
    p = -0.5 * (X - mean_value)' * inv(variance) * (X - mean_value)
    probability = (1 / num) * exp(p)
    endfor
endfunction
function [x] = conjugate_gradient (A, b, x0, tol, max_iter) 
  # Implementati algoritmul pentru metoda gradientului conjugat
  r = b - A * x0;
  v = r;
  x = x0;
  tol_squared = tol * tol;
  k = 1;
  while k <= max_iter && r' * r > tol_squared
    t = (r' * r) / (v' * A * v);
    x = x + t * v;
    r0 = r;
    r = r - t * A * v;
    s = (r' * r) / (r0' * r0);
    v = r + s * v;
    k = k + 1;
  endwhile
endfunction
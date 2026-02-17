function [P] = get_lower_inverse (L)
  # TO DO: Determinati printr-o metoda matriceala neiterativa inversa
  # unei matrici de tipul lower
  I = eye(size(L));
  A = [L, I];
  for i = 1:size(A, 1)
      A(i, :) = A(i, :) / A(i, i);
      for j = 1:size(A, 1)
          if i ~= j
              A(j, :) = A(j, :) - A(i, :) * A(j, i);
          end
      end
  end
  P = A(:, size(L, 2) + 1:end);
endfunction

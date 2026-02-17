function [a] = get_prediction_params (K, y, lambda)
  # TO DO: folosind metode neiterative, implementati logica
  # pentru a obtine vectorul coloana a, asa cum este descris in enuntul temei
  [n, ~] = size(K);
  A = lambda * eye(n) + K;
  L = cholesky (A);
  invL = inv(L);
  invA = invL' * invL; 
  a = lambda * invA * y;
endfunction

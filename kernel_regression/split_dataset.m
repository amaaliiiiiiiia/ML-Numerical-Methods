function [X_train, y_train, X_pred, y_pred] = split_dataset (X, y, percentage)
  # TO DO: împarte setul de date în 2 seturi: 
  # un set de training si un set de test,
  # ambele reprezentate printr-o matrice de features un vector de clase
  # percentage este un parametru considerat intre 0 si 1
  
  # Fiecare linie a matricii X reprezinta x^{(i)} si fiecare element de pe
  # linia coloanei y reprezinta y^{(i)}
  
  total = size(X, 1);
  train = round(percentage * total);
  pred = total - train;
  X_train = X(1:train, :);
  y_train = y(1:train);
  X_pred = X(total+1:total, :);
  y_pred = y(total+1:total);
endfunction

function probs = sample_next_word (text, words_idx, k_secv_idx, k, stoch)
  % return scaled or unscaled probabilities (line of the stochastic matrix) corresponding to the last k-squence of text
  k_sec = text(end - k + 1:end);
  k_idx = k_secv_idx(k_sec);
  probs = stoch(k_idx, :);
endfunction

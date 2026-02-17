function retval = stochastic_matrix(k_secv_corpus, corpus_words, words_set, k_secv_set, k)
    % build the stochastic matrix. Bonus if it is sparse
    % The 'stochastic' matrix SHOULD NOT be scaled (divided by sum of all)
    % It should just be entry-wise
    % This is how the checker tests it, to not have to deal with floating point errors
    n = length(words_set);
    retval = zeros(n, n);
    for i = 1:(n-k+1)
        k_idx = k_secv_set(k_secv_corpus{i});
        word_idx = words_set(corpus_words{i + k});
        if k_idx <= n && word_idx <= n
            retval(k_idx, word_idx) = retval(k_idx, word_idx) + 1;
        endif
    endfor
    for i = 1:n
        suma = sum(retval(i, :));
        if suma ~= 0
            retval(i, :) = retval(i, :) / suma;
        endif
    endfor
endfunction

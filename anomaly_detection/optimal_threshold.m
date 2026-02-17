% Finds the best threshold to use for selecting outliers.
function [best_epsilon, best_F1, associated_precision, associated_recall] = optimal_threshold(truths, probabilities)
    best_F1 = 0;
    minim = min(probabilities);
    maxim = max(probabilities);
    j = (maxim - minim) / 1000;
    for epsilon = minim:j:maxim
        predictions = probabilities < epsilon; % Considerăm toate valorile sub prag ca fiind outlieri
        true_positives = sum(predictions .* truths);
        false_positives = sum(predictions .* (1 - truths));
        false_negatives = sum((1 - predictions) .* truths);
        precision = true_positives / (true_positives + false_positives);
        recall = true_positives / (true_positives + false_negatives);
        F1 = 2 * (precision * recall) / (precision + recall);
        if F1 > best_F1
            best_epsilon = epsilon;
            best_F1 = F1;
            associated_precision = precision;
            associated_recall = recall;
        endif
    endfor
endfunction

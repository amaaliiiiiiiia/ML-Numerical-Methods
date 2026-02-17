# ML Numerical Methods

## 1. Anomaly Detection using Gaussian Distributions
The goal of this task is to identify outliers in a dataset by modeling the underlying data distribution as a Multivariate Gaussian.
- `estimate_gaussian`: Computes the mean vector $\mu$ and the variance/covariance matrix $\Sigma$. It serves as the foundation for defining the "normal" behavior of the dataset.
- `gaussian_distribution`  and `multivariate_gaussian`: Implements the Probability Density Function (PDF). These functions calculate the likelihood of a data point belonging to the distribution.
- `optimal_threshold`: Instead of guessing a threshold, I implemented an iterative search (1000 steps) to find the best $\epsilon$ that maximizes the F1 Score. It balances Precision (avoiding false alarms) and Recall (catching all actual outliers).
- `identify_outliers`: The end-to-end pipeline that estimates parameters, calculates probabilities, and flags anomalies based on the optimized threshold.

## 2. Kernel Regression & Numerical Optimization
This task implements Non-linear Regression using Kernels, solving the optimization problem through both direct and iterative numerical methods.
- Kernel Functions: Includes `linear_kernel`, `polynomial_kernel` and `gaussian_kernel` (RBF), allowing the model to project data into higher-dimensional spaces to find non-linear patterns.
- Data Management: `split_dataset` ensures proper model validation by partitioning data into training and testing subsets based on a configurable percentage.
- Matrix Factorization & Inversion:
  - `cholesky`: Implements the $L \cdot L^T$ decomposition for symmetric positive-definite matrices.
  - `get_lower_inverse`: Uses Gaussian Elimination on an augmented matrix [L|I] to find $L^{-1}$, showcasing manual matrix manipulation.
- Optimization Solvers:
  - `get_predictions_params` (Direct Method): Solves the system using Cholesky decomposition and matrix inversion.
  - `get_prediction_params_iterative` (Iterative Method): Implements the Conjugate Gradient Method. This is a high-performance optimization algorithm used to find the solution vector $a$ with a specific tolerance, making it more efficient for large-scale matrices.
 
## 3. Stochastic Text Generation
A natural language processing task that uses Markov-like chains to generate text based on the probability of word sequences.
- Data Preprocessing: `distinct_words` and `distinct_k_secv` handle tokenization and unique sequence identification using sorting and filtering algorithms.
- Sequence Mapping:
  - `k_secv`: Constructs k-sized sequences (n-grams) from the input tokens, forming the basis for the stochastic model.
  - `word_idx` and `k_secv_idx`: Implements efficient look-up tables using `containers.Map` (dictionaries). This maps strings to numerical indices, significantly speeding up the probability calculations during text generation.

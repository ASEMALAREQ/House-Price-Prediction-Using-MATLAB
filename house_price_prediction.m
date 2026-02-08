% House Price Prediction using Linear Regression

% Load the dataset
dataTable  = readtable('boston_house_prices.xlsx'); % Skip the first row (header)
data = table2array(dataTable);

% Extract features 
X = data(:, [6, 7, 9, 14]);  
y = data(:, 14);  

% Standardize
X = (X - mean(X)) ./ std(X); 

% Shuffle the data 
rand("state", 42);  % Set seed 
rand_idx = randperm(size(X, 1));  % Shuffle the rows
X = X(rand_idx, :);  % Shuffle the feature matrix
y = y(rand_idx);  % Shuffle the target vector

% Split the data 
split_idx = round(0.8 * size(X, 1)); 
X_train = X(1:split_idx, :);  % Training features
y_train = y(1:split_idx);  % Training target
X_test = X(split_idx+1:end, :);  % Testing features
y_test = y(split_idx+1:end);  % Testing target

% Initialize theta (weights) 
theta = 0.5 * ones(size(X_train, 2) + 1, 1);  % +1 for the bias term

% Train the model
X_train = [ones(size(X_train, 1), 1), X_train];  % Add bias term
theta = pinv(X_train' * X_train) * X_train' * y_train;  % Equation for linear regression

% Make predictions on the test set
X_test = [ones(size(X_test, 1), 1), X_test];  % Add bias term to test data
y_pred = X_test * theta;

% Evaluate the model 
MSE = mean((y_pred - y_test).^2);
R2 = 1 - sum((y_pred - y_test).^2) / sum((y_test - mean(y_test)).^2);

% Call the GUI and pass the final theta, y_test, and y_pred
createGUI(theta, y_test, y_pred); 

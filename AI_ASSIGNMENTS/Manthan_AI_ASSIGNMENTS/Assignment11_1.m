clc;
clear;

% Step 1: Training Data

X = [1 2 3 4 5];    % input
T = [2 4 6 8 10];   % Target(y=2x)

X = X';             % Convert to column vector 
T = T';


% Step 2: Network Parameters

input_neurons = 1;
hidden_neurons = 3;
output_neurons = 1;

learning_rate = 0.1;
epochs = 5000;

% Step 3: Initialize Weights & Biases

W1 = rand(hidden_neurons,input_neurons);
b1 = rand(hidden_neurons,1);

W2 = rand(output_neurons,hidden_neurons);
b2 = rand(output_neurons,1);

% Step 4: Activation Functions 

sigmoid = @(X) 1./(1+exp(-X));
sigmoid_derivative = @(X) X.*(1-X);

linear = @(X) X;
linear_dericative = @(X) 1;

% Step 5: Output Before Training

disp("Output Before Training")

for i = 1:length(X)
    z1 = W1 * X(i) + b1;
    a1 = sigmoid(z1);

    z2 = W2 * a1 + b2;
    y = linear(z2);

    fprintf("Input: %d      Output : %.3f\n",X(i) ,y);
end

% Step 6: Training Using Backpropogation

for epoch = 1:epochs
    for i = 1:length(X)

        % Forward Pass
        z1 = W1 * X(i) + b1;
        a1 = sigmoid(z1);

        z2 = W2 * a1 + b2;
        y = linear(z2);

        %Error 
        error = T(i) - y;

        %Backpropogation 
        delta_output = error * linear_dericative(z2);
        delta_hidden = (W2' * delta_output) .* sigmoid_derivative(a1);

        % Weights & Bias Update 
        W2  = W2 + learning_rate * delta_output * a1';
        b2  = b2 + learning_rate * delta_output;

        W1 = W1 + learning_rate * delta_hidden * X(i);
        b1 = b1 + learning_rate * delta_output;
    end
end

% Step 7 : Output After Training 

disp(" ")
disp("Output AFTER Training ")

for i = 1:length(X)
    z1 = W1 * X(i) + b1;
    a1 = sigmoid(z1);
    z2 = W2 * a1 + b2;
    y = linear(z2);

    fprintf("Input: %d    Output:  %.3f     Target: %d\n", ...
        X(i),y,T(i));
end
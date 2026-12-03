clc;
clear;

% Input and target data
X = [1 2 3 4 5];
T = [2 4 6 8 10];

% Create feedforward neural network
net = feedforwardnet(5);

% Disable training window
net.trainParam.showWindow = false;

% Configure network
net = configure(net, X, T);

% Output before training
Y_before = net(X);

% Train the network
net = train(net, X, T);

% Output after training
Y_after = net(X);

% Display results
disp("Input   Target   Before_Training   After_Training");

for i = 1:length(X)
    fprintf("%d       %d        %.2f              %.2f\n", ...
        X(i), T(i), Y_before(i), Y_after(i));
end
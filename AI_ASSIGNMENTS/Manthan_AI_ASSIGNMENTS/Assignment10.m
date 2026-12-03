clc;
clear;

%xor input and target
X = [0 0; 0 1; 1 0; 1 1];
T= [0; 1; 1; 0];

% Initialize weights and biases
W1 = rand(2,2);    %input -> hidden
b1 = rand(1,2);

W2 = rand(2,1);   %hidden -> inputs
b2 = rand(1,1);

lr= 0.5;
epochs= 5000;
sigmoid = @(x) 1./(1+exp(-x));
for e= 1:epochs
    %forward propagation
    hidden_in= X *W1 +b1;
    hidden_out= sigmoid(hidden_in);
    output_in= hidden_out * W2 +b2;
    output = sigmoid(output_in);

    % Back propagation
    error = T - output;
    d_output = error .* output .*(1-output);
    d_hidden = (d_output * W2').* hidden_out .*(1-hidden_out);

    %update weights
    W2  = W2 + lr * hidden_out' * d_output;
    b2 = b2 + lr * sum(d_output);
    W1 = W1 + lr * X' * d_hidden;
    b1 = b1 + lr * sum(d_hidden);

end

%disp results
disp("Xor Neural Network Output")
disp("Input1    Input2   Input3")

for i= 1:4
    fprintf("%d          %d       %.3f\n", X(i,1), X(i,2), output(i));
end
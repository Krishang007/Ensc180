%ENSC lab 5_step3:
%bino_pk(n,p)
%Krishang Sarkar, Feb 6th 2026
%Function:bino_pk(n, p),called form the main function(bernoulliTrial.m) 
% to calculate theoretical values of all P(k)'s
function pk = bino_pk(n, p)
    k_vals = 0:n; % Possible values of k from 0 to n
    pk = zeros(1, length(k_vals)); % Initialize the output vector
    for i = 1:length(k_vals)
        k = k_vals(i);
        pk(i) = nchoosek(n, k) * (p^k) * ((1-p)^(n-k)); 
    end
end
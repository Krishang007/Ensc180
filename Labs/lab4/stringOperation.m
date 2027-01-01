%ENSC lab 4-Q1:
%String operation:Function
%Krishang Sarkar, January 29 2026


%Define a Function with input whose input is a character array (string)
function output = stringOperation(inputStr)
    %step1
    % Task 1: Delete non-English-letter characters
    % isletter() returns a logical array (1 for letters, 0 for others)
    lettersOnly = inputStr(isletter(inputStr));
    
     %step2
    % Task 2: Convert even-indexed letters to upper-case
    % Note: Use the 'lettersOnly' string now so indexing is correct
    lettersOnly(2:2:end) = upper(lettersOnly(2:2:end));
    
    %step3
    % Task 3: Return the new string
    output = lettersOnly;

end


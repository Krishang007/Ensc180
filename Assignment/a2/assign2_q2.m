%ENSC 180 Assign_2:
%Q2:Probability in lottery
%Krishang Sarkar, 2nd March 2026
clear;
clc;
%step1:total number of ways to choose 6 numbers from 49
total_number_of_ways=nchoosek(49,6);
%step2:The probability of a ticket matches all 6 of the winning numbers
p_of6win=nchoosek(6,6)/total_number_of_ways;
%step3: The probability of matching 5 winning numbers
p_of5win = nchoosek(6, 5) * nchoosek(43, 1) / total_number_of_ways;
%step4: The probability of matching 4 winning numbers
p_of4win = nchoosek(6, 4) * nchoosek(43, 2) / total_number_of_ways;
%step5: The probability of matching 3 winning numbers
p_of3win = nchoosek(6, 3) * nchoosek(43, 3) / total_number_of_ways;
%step 6:probability of a ticket matches none of the 6 winning numbers.
p_of0win = nchoosek(6, 0) * nchoosek(43, 6) / total_number_of_ways;
%% Display Results Using sprintf()
output1 = sprintf('Total number of possible tickets: %d\n\n', total_number_of_ways);

output2 = sprintf('Probability of matching all 6 numbers:      %.8e\n', p_of6win);
output3 = sprintf('Probability of matching exactly 5 numbers:  %.8e\n', p_of5win);
output4 = sprintf('Probability of matching exactly 4 numbers:  %.8e\n', p_of4win);
output5 = sprintf('Probability of matching exactly 3 numbers:  %.8e\n', p_of3win);
output6 = sprintf('Probability of matching no winning numbers: %.8e\n', p_of0win);

disp(output1)
disp(output2)
disp(output3)
disp(output4)
disp(output5)
disp(output6)


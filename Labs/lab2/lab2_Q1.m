%ENSC lab 2-Q1:
%using vector operations to speed up the code.
%Krishang Sarkar, January 15 2025
clearvars
close all

for run = 1:3
    fprintf('\n--- Run %d ---\n', run);

    % new random matrix for this run
    M = rand(200);            % uniform (0,1)
    M = round(M * 10);        % multiply and round

    fprintf('Original 4x4 submatrix:\n');
    disp(M(1:4,1:4));

    % loop approach
    M_loop = M;
    tic;
    for a = 2:2:size(M_loop,1)
        for b = 2:2:size(M_loop,2)
            M_loop(a,b) = M_loop(a,b)^2;
        end
    end
    t_loop = toc;
    fprintf('Elapsed (loop): %.6f s\n', t_loop);

    % vectorized approach
    M_vec = M;
    tic;
    M_vec(2:2:end,2:2:end) = M_vec(2:2:end,2:2:end).^2;
    t_vec = toc;
    fprintf('Elapsed (vectorized): %.6f s\n', t_vec);

    disp('Modified 4x4 (vectorized):')
    disp(M_vec(1:4,1:4));
end

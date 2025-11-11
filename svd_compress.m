clear;
% Sets the matrix M as the portico image
M = single(imread("portico.png"));
count = 1;   % Starts a counter for the loop

% Perform SVD on Image, extracting U,S,V
[U,S,V] = svd(M);
% Define p & q, the dimensions of matrix M
p = size(M,1);
q = size(M,2);

% Loop for r
for r = [1,3,5,10,20,50,100,125]
    subplot(2,4,count);
    % Reducing matrices U,S,V
    rU = U(1:p,1:r);
    rS = S(1:r,1:r);
    rV = V(1:q,1:r);
    % Calculating Mr
    Mr = rU*rS*rV';
    imshow(mat2gray(Mr));
    % Get variable info
    red_m = whos('rU','rS','rV');
    % Sum of bytes of Ur, Sr and Vr matrices
    totalBytes = sum([red_m.bytes]);
    title({['\fontsize{14}r = ', num2str(r)], ...
        ['\fontsize{14}Size = ', num2str(totalBytes), ' bytes']});
    count = count + 1;
end
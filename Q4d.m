clear;
% Define parameters
a = 10;
b = 10;
sigma = 3;
sizeN = 20;

% Create meshgrid of values 1-20 for x and y
[x,y] = meshgrid(1:sizeN, 1:sizeN);

% Loop that iterates through different values of T
count = 1;
for T = [0,10,20,30,40,45,50,52]
    subplot(2,4,count) % Prepare subplot
    % Create a matrix N with values with respect to x and y
    N = 255.*exp(-((x-a).^2 + (y-b).^2)/(2.*sigma.^2)) .* sqrt((a-x).^2 + (b-y).^2)./sigma.^2;
    % Set element in matrix E to 0 or 255, according to inequality
    N(N >= T) = 255;
    N(N < T) = 0;
    % Display the matrix as an image, with a title
    imshow(mat2gray(N),'InitialMagnification','fit');
    title(['\fontsize{16}T = ', num2str(T)]);
    count = count + 1;
end

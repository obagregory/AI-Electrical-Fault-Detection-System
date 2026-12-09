
% =========================================================
% Project: AI-Based Electrical Fault Detection System
% Author: Gregory Oba
% File: Data_Collection.m
%
% Description:
% Collects analogue ADC measurements from an ESP32 through
% serial communication and extracts statistical features
% for machine-learning-based fault classification.
%
% Features:
%   1. Root Mean Square (RMS)
%   2. Standard Deviation
%   3. Peak Amplitude
%
% Classification labels:
%   0 = Normal
%   1 = Moderate fault
%   2 = Severe fault
% =========================================================

clc;
clear;

%% Configuration

serialPort = "COM3";
baudRate = 115200;

numSamples = 40;
windowSize = 300;

% Change this label before each data collection run
level = 0;

%% Establish ESP32 serial connection

s = serialport(serialPort, baudRate);

%% Load existing dataset or initialise a new dataset

if exist('features.mat', 'file')

    load('features.mat');

else

    features = [];
    labels = [];

end

%% Collect signal samples

for sample = 1:numSamples

    data = [];

    % Acquire 300 valid ADC measurements
    while length(data) < windowSize

        line = strtrim(readline(s));
        value = str2double(line);

        if ~isnan(value)
            data(end+1) = value;
        end

    end

    %% Extract statistical signal features

    rms_val = sqrt(mean(data.^2));
    std_val = std(data);
    peak_val = max(abs(data));

    %% Store features and corresponding class label

    features = [features; rms_val std_val peak_val];
    labels = [labels; level];

    fprintf('Sample %d/%d collected - Class %d\n', ...
        sample, numSamples, level);

end

%% Save collected dataset

save('features.mat', 'features', 'labels');

disp("Data collection completed.");
disp("Dataset saved to features.mat.");

% Release serial connection
clear s;


% =========================================================
% Project: AI-Based Electrical Fault Detection System
% Author: Gregory Oba
% File: Live_Fault_Detection.m
%
% Description:
% Acquires electrical signal measurements from an ESP32,
% extracts statistical features and identifies electrical
% fault conditions using a trained machine-learning model
% and threshold-based signal assessment.
%
% Classification and alert states:
%   0 = Normal
%   1 = Moderate fault
%   2 = Severe fault
%   3 = No signal
%
% Note:
% State 3 is a threshold-based system status rather than
% a machine-learning classification class.
% =========================================================

clc;
clear;

%% Configuration

serialPort = "COM3";
baudRate = 115200;
windowSize = 300;

noSignalThreshold = 100;
normalStdThreshold = 4;

%% Load trained machine-learning model

load('fault_model_3class.mat', 'model');

%% Establish serial communication

s = serialport(serialPort, baudRate);

%% Acquire live ADC measurements

data = [];

while length(data) < windowSize

    line = strtrim(readline(s));
    value = str2double(line);

    if ~isnan(value)
        data(end+1) = value;
    end

end

%% Visualise acquired electrical signal

figure;
plot(data);
title('Real-Time Electrical Signal');
xlabel('Sample Number');
ylabel('ADC Value');
grid on;

%% Extract statistical signal features

rms_val = sqrt(mean(data.^2));
std_val = std(data);
peak_val = max(abs(data));

features = [rms_val std_val peak_val];

%% Display extracted features

fprintf('RMS: %.4f\n', rms_val);
fprintf('Standard Deviation: %.4f\n', std_val);
fprintf('Peak Amplitude: %.4f\n', peak_val);

%% Evaluate signal condition

if rms_val < noSignalThreshold

    % Threshold-based no-signal detection
    disp("NO SIGNAL");
    writeline(s, "3");

elseif std_val < normalStdThreshold

    % Threshold-based normal condition
    disp("NORMAL");
    writeline(s, "0");

else

    % Machine-learning-based fault classification
    prediction = predict(model, features);

    % Convert text or categorical labels if required
    if ~isnumeric(prediction)
        prediction = str2double(string(prediction));
    end

    if prediction == 0

        disp("NORMAL");
        writeline(s, "0");

    elseif prediction == 1

        disp("MODERATE FAULT");
        writeline(s, "1");

    elseif prediction == 2

        disp("SEVERE FAULT");
        writeline(s, "2");

    else

        warning("Unexpected classification result.");

    end

end

%% Release serial connection

clear s;

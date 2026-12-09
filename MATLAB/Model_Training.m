
% =========================================================
% Project: AI-Based Electrical Fault Detection System
% Author: Gregory Oba
% File: Model_Training.m
%
% Description:
% Trains a Random Forest classifier using statistical
% features extracted from ESP32 ADC measurements.
%
% Implementation note:
% This training script is a reconstructed implementation.
% It has not been verified against the original experiment.
%
% Requirements:
% MATLAB Statistics and Machine Learning Toolbox
% features.mat containing features and labels
% =========================================================

clc;
clear;
close all;

%% Configuration

numTrees = 50;
testRatio = 0.40;

% Set random seed for reproducibility
rng(42);

%% Load collected dataset

load('features.mat', 'features', 'labels');

labels = labels(:);

assert(size(features, 2) == 3, ...
    'Expected three input features.');

assert(size(features, 1) == numel(labels), ...
    'Feature and label counts must match.');

assert(isequal(unique(labels), [0; 1; 2]), ...
    'Dataset must contain all three fault classes.');

assert(all(isfinite(features(:))), ...
    'Dataset contains invalid feature values.');

%% Display dataset information

fprintf('Total samples: %d\n', size(features, 1));
fprintf('Normal samples: %d\n', sum(labels == 0));
fprintf('Moderate samples: %d\n', sum(labels == 1));
fprintf('Severe samples: %d\n', sum(labels == 2));

%% Split dataset into training and testing sets

partition = cvpartition(categorical(labels), ...
    'HoldOut', testRatio);

XTrain = features(training(partition), :);
YTrain = labels(training(partition));

XTest = features(test(partition), :);
YTest = labels(test(partition));

fprintf('Training samples: %d\n', size(XTrain, 1));
fprintf('Testing samples: %d\n', size(XTest, 1));

%% Train Random Forest classifier

model = TreeBagger(numTrees, XTrain, YTrain, ...
    'Method', 'classification', ...
    'OOBPrediction', 'on');

%% Evaluate model performance

predictions = predict(model, XTest);
predictions = str2double(string(predictions));

correctPredictions = sum(predictions == YTest);

accuracy = correctPredictions / numel(YTest) * 100;

fprintf('Correct predictions: %d/%d\n', ...
    correctPredictions, numel(YTest));

fprintf('Testing accuracy: %.2f%%\n', accuracy);

%% Generate confusion matrix

figure;

confusionchart(YTest, predictions, ...
    'Title', 'Electrical Fault Classification', ...
    'RowSummary', 'row-normalized', ...
    'ColumnSummary', 'column-normalized');

%% Visualise out-of-bag classification error

figure;

plot(oobError(model), 'LineWidth', 1.5);

xlabel('Number of Decision Trees');
ylabel('Out-of-Bag Classification Error');
title('Random Forest Training Performance');

grid on;

%% Save trained model

save('fault_model_3class.mat', 'model');

disp("Model training completed.");
disp("Trained model saved successfully.");

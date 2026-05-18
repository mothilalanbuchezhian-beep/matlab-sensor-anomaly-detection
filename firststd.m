% Sampling setup
fs = 10;                        % 10 Hz sampling frequency
t = 0:1/fs:200;                 % simulate 200 seconds of data

% Sensor 1: engine temperature (normal ~100C with small noise)
sensor1 = 100 + 2*sin(0.05*t) + 0.5*randn(size(t));

% Sensor 2: oil pressure (normal ~3 bar)
sensor2 = 3 + 0.2*sin(0.1*t) + 0.05*randn(size(t));

% Sensor 3: vibration level (normal ~0, small oscillations)
sensor3 = 0.05*sin(0.2*t) + 0.01*randn(size(t));

% Combine into one dataset [N x 3]
normalData = [sensor1' sensor2' sensor3'];

% Train autoencoder with bottleneck size = 5 (compressed features)
autoenc = trainAutoencoder(normalData', 5, ...
    'MaxEpochs',100, ...
    'L2WeightRegularization',0.001, ...
    'SparsityRegularization',4, ...
    'SparsityProportion',0.05);

% Reconstruct normal data
reconNormal = predict(autoenc, normalData');

% Reconstruction error (difference between input & output)
reconError = vecnorm(reconNormal - normalData');

% Set threshold = mean + 3*std of normal reconstruction error
threshold = mean(reconError) + 3*std(reconError);

% Copy normal data
testData = normalData;

% Inject anomalies
testData(800:820,1) = 160;   % Engine overheat
testData(1200:1210,2) = 0.5; % Oil pressure drop
testData(1500:1510,3) = 1.0; % High vibration

% Reconstruct using autoencoder
reconTest = predict(autoenc, testData');
errorTest = vecnorm(reconTest - testData');

% Detect anomalies
anomalyIdx = errorTest > threshold;

figure;
subplot(4,1,1);
plot(t, testData(:,1),'b'); hold on;
plot(t(anomalyIdx), testData(anomalyIdx,1),'ro');
ylabel('Temp (°C)'); title('Sensor 1: Engine Temperature');

subplot(4,1,2);
plot(t, testData(:,2),'b'); hold on;
plot(t(anomalyIdx), testData(anomalyIdx,2),'ro');
ylabel('Pressure (bar)'); title('Sensor 2: Oil Pressure');

subplot(4,1,3);
plot(t, testData(:,3),'b'); hold on;
plot(t(anomalyIdx), testData(anomalyIdx,3),'ro');
ylabel('Vibration (g)'); title('Sensor 3: Vibration');

subplot(4,1,4);
plot(t,errorTest,'k'); hold on;
yline(threshold,'r--','Threshold');
ylabel('Error'); xlabel('Time (s)');
title('Reconstruction Error (Anomaly Detection)');

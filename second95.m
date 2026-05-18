% Example reconstruction errors for normal data
reconError = [0.5, 0.6, 0.4, 0.55, 0.45, 0.52, 0.48, 0.51, 0.49, 0.53];

% 1. Threshold using mean + 3*std
mean_val = mean(reconError);
std_val = std(reconError);
threshold_mean3std = mean_val + 3*std_val;

% 2. Threshold using 95th percentile
threshold_95perc = prctile(reconError, 95);

% Display thresholds
fprintf('Threshold (mean+3*std): %.3f\n', threshold_mean3std);
fprintf('Threshold (95th percentile): %.3f\n', threshold_95perc);

% New sample errors to test
newErrors = [0.52, 0.58, 0.61, 0.7];

% Flag anomalies
for i = 1:length(newErrors)
    if newErrors(i) > threshold_mean3std
        fprintf('Sample %d (%.2f) → Anomaly (mean+3*std)\n', i, newErrors(i));
    else
        fprintf('Sample %d (%.2f) → Normal (mean+3*std)\n', i, newErrors(i));
    end
    
    if newErrors(i) > threshold_95perc
        fprintf('Sample %d (%.2f) → Anomaly (95th percentile)\n', i, newErrors(i));
    else
        fprintf('Sample %d (%.2f) → Normal (95th percentile)\n', i, newErrors(i));
    end
end

% Student Academic Performance Analysis

% Load data
data = readtable('student_data.csv');

% Display first few rows
disp(head(data));

%% Basic Statistics

% Mean
mean_math = mean(data.Math_Score);
mean_science = mean(data.Science_Score);
mean_english = mean(data.English_Score);
mean_final = mean(data.Final_Percentage);

% Standard Deviation
std_math = std(data.Math_Score);
std_science = std(data.Science_Score);
std_english = std(data.English_Score);
std_final = std(data.Final_Percentage);

% Display results
disp('Mean Scores:');
disp([mean_math, mean_science, mean_english, mean_final]);

disp('Standard Deviation:');
disp([std_math, std_science, std_english, std_final]);

%% Correlation Analysis

% Attendance vs Final Percentage
corr_attendance = corr(data.Attendance_Percentage, data.Final_Percentage);

% Study Hours vs Final Percentage
corr_study = corr(data.Study_Hours_Per_Day, data.Final_Percentage);

disp('Correlation (Attendance vs Final):');
disp(corr_attendance);

disp('Correlation (Study Hours vs Final):');
disp(corr_study);

%% Visualization

% Histogram of Final Percentage
figure;
histogram(data.Final_Percentage);
title('Distribution of Final Percentage');

% Scatter: Attendance vs Final
figure;
scatter(data.Attendance_Percentage, data.Final_Percentage);
title('Attendance vs Final Percentage');
xlabel('Attendance (%)');
ylabel('Final Percentage');

% Scatter: Study Hours vs Final
figure;
scatter(data.Study_Hours_Per_Day, data.Final_Percentage);
title('Study Hours vs Final Percentage');
xlabel('Study Hours per Day');
ylabel('Final Percentage');
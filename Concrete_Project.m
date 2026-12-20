
clc;
clear;
close all;



data = readtable('Concrete_Data.xls');

disp('First five rows:');
head(data);

disp('Dataset summary:');
summary(data);



X = table2array(data(:,1:8));
y = data{:,9};



rng(42);

cv = cvpartition(size(X,1),'HoldOut',0.20);

XTrain = X(training(cv),:);
XTest = X(test(cv),:);

yTrain = y(training(cv));
yTest = y(test(cv));




mdlLinear = fitlm(XTrain,yTrain);
predLinear = predict(mdlLinear,XTest);


mdlTree = fitrtree(XTrain,yTrain);
predTree = predict(mdlTree,XTest);


mdlForest = TreeBagger(100,XTrain,yTrain, ...
    'Method','regression', ...
    'OOBPrediction','on', ...
    'OOBPredictorImportance','on');

predForest = predict(mdlForest,XTest);
predForest = str2double(predForest);



MAE = [mean(abs(yTest-predLinear)), ...
    mean(abs(yTest-predTree)), ...
    mean(abs(yTest-predForest))];

RMSE = [sqrt(mean((yTest-predLinear).^2)), ...
    sqrt(mean((yTest-predTree).^2)), ...
    sqrt(mean((yTest-predForest).^2))];

R2 = [1-sum((yTest-predLinear).^2)/sum((yTest-mean(yTest)).^2), ...
    1-sum((yTest-predTree).^2)/sum((yTest-mean(yTest)).^2), ...
    1-sum((yTest-predForest).^2)/sum((yTest-mean(yTest)).^2)];

ModelComparison = table(MAE',RMSE',R2', ...
    'VariableNames',{'MAE','RMSE','R2'}, ...
    'RowNames',{'Linear Regression','Decision Tree','Random Forest'});

disp(ModelComparison);
fprintf('Random Forest MAE: %.4f MPa\n', ...
    calculateMAE(yTest,predForest));

figure;
histogram(y);
title('Distribution of Concrete Compressive Strength');
xlabel('Compressive Strength (MPa)');
ylabel('Number of Samples');
grid on;


figure;
scatter(X(:,8),y,'filled');
title('Concrete Age vs Compressive Strength');
xlabel('Age (Days)');
ylabel('Compressive Strength (MPa)');
grid on;


figure;
scatter(X(:,1),y,'filled');
title('Cement Content vs Compressive Strength');
xlabel('Cement Content (kg/m^3)');
ylabel('Compressive Strength (MPa)');
grid on;


figure;
correlationMatrix = corr(X);
heatmap({'Cement','Slag','Fly Ash','Water', ...
    'Superplasticizer','Coarse Aggregate','Fine Aggregate','Age'}, ...
    {'Cement','Slag','Fly Ash','Water', ...
    'Superplasticizer','Coarse Aggregate','Fine Aggregate','Age'}, ...
    correlationMatrix);
title('Correlation Heatmap of Concrete Inputs');

figure;
scatter(yTest,predForest,'filled');
hold on;
plot([min(yTest) max(yTest)], ...
    [min(yTest) max(yTest)],'r--');
title('Random Forest: Predicted vs Actual');
xlabel('Actual Strength (MPa)');
ylabel('Predicted Strength (MPa)');
grid on;


residuals = yTest-predForest;

figure;
scatter(predForest,residuals,'filled');
hold on;
yline(0,'r--');
title('Random Forest Residual Plot');
xlabel('Predicted Strength (MPa)');
ylabel('Residuals (MPa)');
grid on;


importance = mdlForest.OOBPermutedPredictorDeltaError;

figure;
bar(importance);
title('Random Forest Feature Importance');
xlabel('Concrete Variables');
ylabel('Importance Score');
xticklabels({'Cement','Slag','Fly Ash','Water', ...
    'Superplasticizer','Coarse Aggregate','Fine Aggregate','Age'});
xtickangle(45);
grid on;
function errorValue = calculateMAE(actual,predicted)

errorValue = mean(abs(actual-predicted));

end

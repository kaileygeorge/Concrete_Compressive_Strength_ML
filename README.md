# Concrete_Compressive_Strength_ML
Machine learning analysis of concrete compressive strength using MATLAB
This project uses MATLAB and machine learning to predict the compressive strength of concrete. I tested three models: Linear Regression, Decision Tree, and Random Forest.The goal was to see which model could make the most accurate predictions using concrete mixture information.
The dataset comes from the UCI Machine Learning Repository.
It contains 1,030 samples and 8 input variables:
•	Cement
•	Blast Furnace Slag
•	Fly Ash
•	Water
•	Superplasticizer
•	Coarse Aggregate
•	Fine Aggregate
•	Age
Measured in MPa.
Three machine learning models were trained:
1.	Linear Regression
2.	Decision Tree Regression
3.	Random Forest Regression
Model Results
      Model        MAE      RMSE    R^2
Linear Regression	8.2576	10.3940	0.57162
Decision Tree	4.6514	6.3013	0.84256
Random Forest	4.2870	5.5359	0.87848
Random Forest performed the best because it had the lowest prediction errors and the highest R² score.
Tools Used:
•	MATLAB Online
•	MATLAB Statistics and Machine Learning Toolbox
•	GitHub
Author:
Student Name:Kailey George
Course: ESC 113
Reference:
Yeh, I.-C. (1998). Concrete Compressive Strength [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5PK67

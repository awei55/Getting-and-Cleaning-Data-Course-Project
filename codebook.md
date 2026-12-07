# Code Book

This code book describes the data in `tidy_data.txt`, the variables it contains, and what it measures.

## 1. The raw data

**Source:** 
<http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones>

**Files used by the script:**

 `features.txt` - Names of the 561 features
`activity_labels.txt` - Activity codes (1–6) and their names
`train/X_train.txt`, `test/X_test.txt` - Calculated sensor data
`train/y_train.txt`, `test/y_test.txt` - Activity labels per observation in X
`train/subject_train.txt`, `test/subject_test.txt`  Subject ID (1–30) for each window


## Variables:

### Identifying Variables


| Index | Feature |
| --- | --- |
| 1 | Subject |
| 2 | activityLabel |

### Measurement Variables


| Index | Feature |
| --- | --- |
| 3 | TimeBodyAcc-Mean-X |
| 4 | TimeBodyAcc-Mean-Y |
| 5 | TimeBodyAcc-Mean-Z |
| 6 | TimeBodyAcc-STD-X |
| 7 | TimeBodyAcc-STD-Y |
| 8 | TimeBodyAcc-STD-Z |
| 9 | TimeGravityAcc-Mean-X |
| 10 | TimeGravityAcc-Mean-Y |
| 11 | TimeGravityAcc-Mean-Z |
| 12 | TimeGravityAcc-STD-X |
| 13 | TimeGravityAcc-STD-Y |
| 14 | TimeGravityAcc-STD-Z |
| 15 | TimeBodyAccJerk-Mean-X |
| 16 | TimeBodyAccJerk-Mean-Y |
| 17 | TimeBodyAccJerk-Mean-Z |
| 18 | TimeBodyAccJerk-STD-X |
| 19 | TimeBodyAccJerk-STD-Y |
| 20 | TimeBodyAccJerk-STD-Z |
| 21 | TimeBodyGyro-Mean-X |
| 22 | TimeBodyGyro-Mean-Y |
| 23 | TimeBodyGyro-Mean-Z |
| 24 | TimeBodyGyro-STD-X |
| 25 | TimeBodyGyro-STD-Y |
| 26 | TimeBodyGyro-STD-Z |
| 27 | TimeBodyGyroJerk-Mean-X |
| 28 | TimeBodyGyroJerk-Mean-Y |
| 29 | TimeBodyGyroJerk-Mean-Z |
| 30 | TimeBodyGyroJerk-STD-X |
| 31 | TimeBodyGyroJerk-STD-Y |
| 32 | TimeBodyGyroJerk-STD-Z |
| 33 | TimeBodyAccMag-Mean |
| 34 | TimeBodyAccMag-STD |
| 35 | TimeGravityAccMag-Mean |
| 36 | TimeGravityAccMag-STD |
| 37 | TimeBodyAccJerkMag-Mean |
| 38 | TimeBodyAccJerkMag-STD |
| 39 | TimeBodyGyroMag-Mean |
| 40 | TimeBodyGyroMag-STD |
| 41 | TimeBodyGyroJerkMag-Mean |
| 42 | TimeBodyGyroJerkMag-STD |
| 43 | FrequencyBodyAcc-Mean-X |
| 44 | FrequencyBodyAcc-Mean-Y |
| 45 | FrequencyBodyAcc-Mean-Z |
| 46 | FrequencyBodyAcc-STD-X |
| 47 | FrequencyBodyAcc-STD-Y |
| 48 | FrequencyBodyAcc-STD-Z |
| 49 | FrequencyBodyAccJerk-Mean-X |
| 50 | FrequencyBodyAccJerk-Mean-Y |
| 51 | FrequencyBodyAccJerk-Mean-Z |
| 52 | FrequencyBodyAccJerk-STD-X |
| 53 | FrequencyBodyAccJerk-STD-Y |
| 54 | FrequencyBodyAccJerk-STD-Z |
| 55 | FrequencyBodyGyro-Mean-X |
| 56 | FrequencyBodyGyro-Mean-Y |
| 57 | FrequencyBodyGyro-Mean-Z |
| 58 | FrequencyBodyGyro-STD-X |
| 59 | FrequencyBodyGyro-STD-Y |
| 60 | FrequencyBodyGyro-STD-Z |
| 61 | FrequencyBodyAccMag-Mean |
| 62 | FrequencyBodyAccMag-STD |
| 63 | FrequencyBodyAccJerkMag-Mean |




## 2. Details

### Identifying Variables

| Index | Feature | Description | Value |
| --- | --- | --- | --- |
| 1 | subject | ID of the volunteer | Integer, 1 to 30 |
| 2 | activity | Activity performed | WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING |


### Transformations

The R script:

1. Merges the training and the test sets to create one data set.
 
2. Extracts only the measurements on the mean and standard deviation for each measurement.
 
3. Uses descriptive activity names to name the activities in the data set
 
4. Appropriately labels the data set with descriptive variable names.
 
5. Creates a tidy data set with the average of each variable for each activity and each subject.

### Measurements

Each of the 66 measurement columns holds the average, for one subject and one activity, of the mean or standard-deviation feature from the original data.

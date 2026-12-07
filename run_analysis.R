# Merges the training and the test sets to create one data set.
# 
# Extracts only the measurements on the mean and standard deviation for each measurement.
# 
# Uses descriptive activity names to name the activities in the data set
# 
# Appropriately labels the data set with descriptive variable names.
# 
# From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.



setwd("D:/Medical/Courses/UCI HAR Dataset")
library(dplyr)


# read features.txt and activity labels


features<-read.table("features.txt")
names(features)<-c("featureLabel","featureName")

activity<-read.table("activity_labels.txt")
names(activity)<-c("activityLabel","activityName")


# read test and train datasets


# TEST

subjecttest<-read.table("test/subject_test.txt")
names(subjecttest)<-c("Subject")

Xtest<-read.table("test/X_test.txt")
names(Xtest)<-features$featureName

ytest<-read.table("test/y_test.txt")
names(ytest)<-c("activityLabel")


#TRAIN

subjecttrain<-read.table("train/subject_train.txt")
names(subjecttrain)<-c("Subject")

Xtrain<-read.table("train/X_train.txt")
names(Xtrain)<-features$featureName

ytrain<-read.table("train/y_train.txt")
names(ytrain)<-c("activityLabel")


test<-cbind(subjecttest, Xtest, ytest)

train<-cbind(subjecttrain, Xtrain, ytrain)


# merge test and train, combine row


full<-rbind(test,train)


# extract mean(), std() based on features.txt index


keepfeatures<-grep("mean\\(\\)|std\\(\\)", names(full))

statdata<-full%>%select(Subject, all_of(keepfeatures), activityLabel)


# read activity labels and apply it to y column


statdata$activityLabel<-factor(statdata$activityLabel,levels=activity$activityLabel, labels=activity$activityName) 


# add descriptive variable naming


names(statdata)<-names(statdata)%>%
  
  gsub("\\(\\)","",.)%>%
  gsub("^t","Time",.)%>%
  gsub("^f","Frequency",.)%>%
  gsub("BodyBody","Body",.)%>%
  gsub("std","STD",.)%>%
  gsub("mean","Mean",.)


# create another dataset, index for each activity then each subject, get average of each variable, 30*6 rows


tidymeans<-statdata%>%
  group_by(Subject, activityLabel)%>%
  summarise(across(everything(), mean), .groups = "drop")




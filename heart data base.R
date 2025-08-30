library(caret)
library(rpart)
library(rpart.plot)
heart<-read.csv(file.choose(),header=TRUE,sep="\t")
summary(heart)
str(heart)

heart$sex<-as.factor(heart$sex)
heart$hd<-as.factor(heart$hd)
cp<-as.factor(heart$cp)

set.seed(1234)
index<-sample(1:nrow(heart),size=0.7*nrow(heart))
train<-heart[index,]
test<-heart[-index,]
Tree_model<-rpart(hd~.,data=train,method="class") #what #WHERE #HOW
pred<-predict(Tree_model,test,type="class")
table(Predicted=pred,Actual=test$hd)
mean(pred=test$hd)

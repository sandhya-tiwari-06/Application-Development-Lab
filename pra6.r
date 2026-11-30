#1
emp<-data.frame(
  id=c(1,2,3,4,5,6,7,8),
  name=c("Rick","Dan","Michelle","Ryan","Gary","Nina","Simon","Guru"),
  salary=c(623.3,515.2,611,729,843.25,578,632.8,722.5),
  start.date=as.Date(c("2012-01-01","2013-09-23","2014-11-15","2014-05-11",
                       "2015-03-27","2013-05-21","2013-07-30","2014-06-17")),
  dept=c("IT","Operations","IT","HR","Finance","IT","Operations","Finance")
)

emp
#2
grade<-c("O","E","A","B","C","D","F")

cse1<-c(0,3,3,5,8,29,5)
it4<-c(1,10,19,24,17,7,4)
csse1<-c(0,3,6,18,28,8,7)

data<-data.frame(grade,cse1,it4,csse1)

data
overall_freq<-cse1+it4+csse1

freq_table<-data.frame(grade,cse1,it4,csse1,overall_freq)

freq_table
total_cse1<-sum(cse1)
total_it4<-sum(it4)
total_csse1<-sum(csse1)
total_overall<-sum(overall_freq)

percent_table<-data.frame(
  grade,
  cse1_percent=(cse1/total_cse1)*100,
  it4_percent=(it4/total_it4)*100,
  csse1_percent=(csse1/total_csse1)*100,
  overall_percent=(overall_freq/total_overall)*100
)

percent_table
total_students<-data.frame(
  Section=c("CSE-1","IT-4","CSSE-1","Overall"),
  Total=c(total_cse1,total_it4,total_csse1,total_overall)
)

total_students
#4
# Ice Cream Sales vs Temperature

# Step 1: Create the data
temperature <- c(14.2, 16.4, 11.9, 15.2, 18.5, 22.1, 19.4, 25.1, 23.4, 18.1, 22.6, 17.2)
sales <- c(215, 325, 185, 332, 406, 522, 412, 614, 544, 421, 445, 408)

# Step 2: Create a data frame
ice_cream_data <- data.frame(Temperature = temperature, Sales = sales)

# Step 3: View the data
print(ice_cream_data)

# Step 4: Plot Sales vs Temperature
plot(ice_cream_data$Temperature, ice_cream_data$Sales,
     main = "Ice Cream Sales vs Temperature",
     xlab = "Temperature (°C)",
     ylab = "Sales",
     pch = 19, col = "blue")

# Step 5: Fit a simple linear regression model
model <- lm(Sales ~ Temperature, data = ice_cream_data)
summary(model)

# Step 6: Add regression line to the plot
abline(model, col = "red", lwd = 2)

# Step 7: Predict sales for a new temperature (example: 20°C)
predict(model, data.frame(Temperature = 20))

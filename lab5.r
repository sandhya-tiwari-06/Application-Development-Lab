#1
# Allow overwrite (fail-fast handled)
if (file.exists("Student.csv")) {
  file.remove("Student.csv")
}

student <- data.frame(
  rollno = 1:10,
  name = c("Amit","Neha","Rahul","Pooja","Ravi","Sneha","Kiran","Anjali","Vikas","Ritu"),
  branch = c("CSE","IT","ECE","CSE","ME","IT","CSE","EEE","IT","CSE"),
  percentage = c(85,78,72,90,65,88,82,70,76,92),
  DOA = as.Date(c("2021-04-20","2021-05-01","2021-06-10","2021-07-15",
                  "2021-03-18","2021-05-20","2021-08-05","2021-04-25",
                  "2021-05-30","2021-09-01"))
)

write.csv(student, "Student.csv", row.names = FALSE)

students <- read.csv("Student.csv")
print(students)
View(students)
#2
max_student <- students[students$percentage == max(students$percentage), ]
print(max_student)
#3
it_cse <- students[students$branch == "IT" | students$branch == "CSE", ]
print(it_cse)
#4
cse_80 <- students[students$branch == "CSE" & students$percentage >= 80, ]
print(cse_80)
#5
students$DOA <- as.Date(students$DOA)

after_may <- students[students$DOA >= as.Date("2021-05-01"), ]
print(after_may)
#6
write.table(students[, c("rollno","name","branch","percentage")],
            "Student.tsv", sep = "\t", row.names = FALSE)
tsv <- read.table("Student.tsv", header = TRUE, sep = "\t")

dup <- tsv[duplicated(tsv$percentage), ]
print(dup)
#7
data(mtcars)
head(mtcars)
summary(mtcars$mpg)
plot(mtcars$wt, mtcars$mpg)
cor(mtcars$mpg, mtcars$hp)




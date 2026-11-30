#1
values <- list(Inf, NA, NaN, "")

for (v in values) {
  cat("Value:", v, "\n")
  cat("Class:", class(v), "\n")
  cat("Type:", typeof(v), "\n")
  cat("Mode:", mode(v), "\n")
  cat("Storage mode:", storage.mode(v), "\n\n")
}
#2
set.seed(1)

pets <- sample(c("dog", "cat", "hamster", "goldfish"),
               size = 1000, replace = TRUE)

head(pets)        # first few values
table(pets)       # count of each pet
#3
data(beaver1)
data(beaver2)

beaver1$id <- 1
beaver2$id <- 2

combined <- rbind(beaver1, beaver2)

subset(combined, temp > 10)
#4
 students <- data.frame(
   RollNo = c(3894, 3875, 3893, 3898),
   Name = c("sandhya", "shweta", "garima", "dips"),
   Department = c("CS", "IT", "CS", "ECE"),
   Course = c("BTech", "BTech", "MTech", "BTech"),
   Year = c(2022, 2023, 2022, 2024)
   )
 print_by_year <- function(year) {
   students[students$Year == year, "Name"]
 }
 print_by_year(2022)
 print_by_roll <- function(roll) {
   students[students$RollNo == roll, ]
 }
 print_by_roll(3894)
 
#5 
 count_vowels <- function(str) {
   vowels <- gregexpr("[aeiouAEIOU]", str)
   sum(sapply(vowels, length))
 }
 
 count_vowels("Hello World")
 #6
 reverse_string <- function(str) {
   paste(rev(strsplit(str, "")[[1]]), collapse = "")
 }
 
 reverse_string("Sandhya")
 #7
 str <- "Happy Valentine Week"
 
 substr(str, 7, 11) <- "V-Day"
 str
 #8
 str <- "Welcome to College"
 sub_str <- "to"
 
 pos <- regexpr(sub_str, str)
 pos
 
 new_str <- paste0(
   substr(str, 1, pos - 1),
   "to New ",
   substr(str, pos, nchar(str))
 )
 new_str
 #9
 
 text <- "Grim   return   to   the   planet   of   apes!!"
 
 gsub("\\s+", " ", text)
 #10
 # Read month and year from keyboard
 month <- as.integer(readline("Enter month (1-12): "))
 year  <- as.integer(readline("Enter year: "))
 
 # Month name
 month_name <- month.name[month]
 cat("\n", month_name, year, "\n")
 
 # Days of the week
 days <- c("Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat")
 cat(paste(days, collapse = "  "), "\n")
 
 # First day of the month
 first_day <- as.Date(paste(year, month, "1", sep = "-"))
 start_day <- as.integer(format(first_day, "%w"))
 
 # Number of days in month
 days_in_month <- as.integer(format(
   as.Date(paste(year, month + 1, "1", sep = "-")) - 1, "%d"
 ))
 
 # Print initial spaces
 for (i in 1:start_day) {
   cat("     ")
 }
 
 # Print dates
 for (date in 1:days_in_month) {
   cat(sprintf("%3d  ", date))
   if ((date + start_day) %% 7 == 0) {
     cat("\n")
   }
 }
 #11
 v <- c("red", "blue", "green")
 
 if (!is.factor(v)) {
   v <- factor(v)
 }
 
 v
 levels(v)
 #12
 names <- c("Ravi", "Sandhya", "Sneha", "Ravi", "Saurav",
            "Pooja", "Saurav", "Ravi", "Sneha", "Kiran")
 
 f <- factor(names)
 f
 levels(f)
 
 f <- factor(f, levels = sort(levels(f)))
 f
 #13
 transaction <- data.frame(
   Division = 1,
   Product = "A",
   Quantity = 50,
   Cost = 10
 )
 inventory <- data.frame(
   Division = integer(),
   Product = character(),
   Quantity = integer(),
   Cost = numeric()
 )
 
 inventory <- rbind(inventory, transaction)
 inventory
 inventory$TotalValue <- inventory$Quantity * inventory$Cost
 sum(inventory$TotalValue)
 
 
 
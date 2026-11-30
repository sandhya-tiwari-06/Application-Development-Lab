set.seed(1)

pets <- sample(c("dog", "cat", "hamster", "goldfish"),
               size = 1000, replace = TRUE)

head(pets)        # first few values
table(pets)       # count of each pet

# SET A
# Multiplication table:
display_table=function(number)
{
  for(i in 1:10)
  {
    print(paste(number, "x", i, "=", number*i))
  }
}
display_table(number)
number <- as.integer(readline("Enter number to find its multiplication table: "))

# Sort list of strings
list_names <- list("Dnyaneshwar", "FALSE", "TRUE", "Kiran", "Mahek", "Rohan")
print(list_names)
vector_names <- unlist(list_names)
cat("Sorted list: ", sort(vector_names, decreasing = TRUE))

# Create list of employees and perform Display, Adding name, deleting name
emp <- list("Rohan", "Vishal", "Gautami", "Jagruti")
print("Original Employees: ")
print(emp)
emp <- append(emp, "Dnyaneshwar")
print("After adding employee")
print(emp)
emp[3] = NULL
print("After removing employee")
print(emp)


# SET B
# Reverse a number and calculate its sum
reverse_sum = function(n)
{
  cat("Original number entered is: ", n, "\n")
  rev <- 0
  sum <- 0
  while(n > 0)
  {
    dig <- n %% 10
    rev <- (rev * 10) + dig
    sum <- sum + dig
    n <- n %/% 10
  }
  cat("Reversed number is: ", rev, "\n")
  cat("Sum of digits in number is: ", sum, "\n")
}
num <- as.integer(readline("Enter a number to reverse it and sum the digits: "))
reverse_sum(num)


# Metrix sum 
A <- matrix(c(1, 2, 3, 4), nrow = 2, ncol = 2)
B <- matrix(c(5, 6, 7, 8), nrow = 2, ncol = 2)
result <- matrix(0, nrow=2, ncol=2)

for(i in 1:nrow(A))
{
  for(j in 1:ncol(A))
  {
    result[i, j] <- A[i, j] + B[i, j]
  }
}
print("Result using loop: ")
print(result)

# Concatenate two factors
fac1 <- factor(letters[1:3])
print ("Factor1 : ")
print (fac1)
# extracting levels of factor1
level1 <- levels(fac1)[fac1]
print(level1)
# 
sapply(fac1,class)

fac2 <- factor(c(1:4))
print ("Factor2 : ")
print (fac2)
# extracting levels of factor2
level2 <- levels(fac2)[fac2]
print(level2)
# applies class to each level and check datatype
#sapply(fac2,class)


# combine into one factor
combined <- factor(c( level1,level2 ))
print ("Combined Factor : ")
print (combined)
# 
#sapply(combined,class)

# Create dataframe using two vectors and display the duplicate elements
names <- c("Rohan", "Dnyaneshwar", "Varsha", "Neha", "Muskan", "Prachi", "Neha")
rolls <- c(131, 99, 87, 92, 31, 135, 92)
data <- data.frame(names, rolls)
print("Original data")
print(data)
print("Printing only the duplicate values: ")
print(data[duplicated(data),])
print("Printing only the unique values: ")
print(unique(data))

# perform on inbuilt data women
women_data <- women
print(women_data)
# weight greater than 120
print(women_data[women_data$weight > 120,])
# sort in aescending and descending order of weight
print("Aescening sort")
print(women_data[order(women_data$weight),])
print("Descending sort")
print(women_data[order(-women_data$weight),])

# perform on inbuilt data -> mtcar
cars_data <- mtcars
print
# cars with mpg > 20
print("Cars with mpg > 20")
print(cars_data[cars_data$mpg > 20,])
# subset of cars with mpg > 15
high_mpg <- subset(cars_data[cars_data$mpg > 15,])
print(high_mpg)
# all cars with 4 gears
print("Cars with only 4 gears: ")
print(cars_data[cars_data$gear == 4,])

# SET C:
data <- airquality
data <- na.omit(data)
plot(data$Wind, data$Temp, main = "Wind speed vs Temperature", xlab = "Wind Speed", ylab = "Temperature", axes = TRUE)

data$Month <- as.factor(data$Month)
plot(data$Ozone, data$Wind, main = "Ozone vs Wind Speed relationship", xlab = "Ozone", ylab = "Wind Speed", col = data$Month, pch=as.numeric(data$Month)+15, axes = TRUE)
legend("topright", legend = levels(data$Month), col = 1:length(levels(data$Month)), pch = 1:length(levels(data$Month))+15)

bardata <- data[data$Temp > 70,]
barplot(height = bardata$Ozone, main = "Ozone level on days temperature > 70", xlab = "Temperature", ylab = "Ozone level", names.arg = bardata$Temp, border = "brown", col = "thistle")

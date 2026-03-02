nested <- c(5, 6, 7)

# vector creation
v1 <- c(1, 2, 3, 4)
v2 <- c(5L, 6L, 7L ,8L)
print(typeof(v1))
print(typeof(v2))
cat("Printing vector 1: ", v1, "\n")
cat("Printing vector 2: ", v2, '\n')

# Vector operations
print(v1 + v2)
print(v1 - v2)
print(v1 * v2)
cat("Normal division: ", v1 / v2)
cat("Integer division: ", v1 %/% v2)
cat("Modulus: ", v1 %% v2)
cat("Combining two lists: ", c(v1, v2))


# Indexing 
# Logical Indexing
a <- c(1, 2, 3, 4, 5, 6)
a[c(TRUE, FALSE, TRUE, TRUE, FALSE, TRUE)]

names <- c("Rohan", "Dnyaneshwar", "Varsha", "Neha", "Prachi", "Muskan")
L <- c(TRUE, FALSE, TRUE, TRUE, FALSE, NA)
names[L]

# Numeric indexing
names[c(1, 4, 4, 6)]
typeof(NA)

# Slicing
names[1:4]    # Index starts from 1
#names[1:4:-1]

# Sorting
vec <- c(12, 11, 31, 3, 4)
cat("Ascending(default sorting): ", sort(vec))
cat("Descending(default sorting): ", sort(vec, decreasing = TRUE))

# LIST -> Heterogenous elements
l <- list(2, c(4, 5, 7), TRUE, list(8,9,10), matrix(1:6, ncol = 3))
l_row <- list(2, c(4, 5, 7), TRUE, list(8,9,10), matrix(1:6, ncol = 3, byrow = TRUE))
print(l)
print(l_row)

two_d_list <- list(list(2, 4, 6, 8, 0))
two_d_list
one_d_list <- list(2, 4, 6, 8, 0)
index_names <- c(1, 2, 3, 4, 5)
names(one_d_list) <- index_names
print(one_d_list)
random <- list(2, 1, 11, 31, 12)
print(random)
#sort(random)
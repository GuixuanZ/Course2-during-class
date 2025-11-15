### lapply : a loop

x <- list(a = 1:5, b = rnorm(10))
lapply(x, mean)

x <- 1:4
lapply(x, runif)

x <- list(a = matrix(1:4, 2, 2), b = matrix(1:6, 2, 3))
x
lapply(x, function(elt) elt[ ,1])  ##anonamous function



### sapply: a simplify result of lapply
# lapply returns a list
# sapply returns a vector 

x <- list(a = 1:4, b = rnorm(10), c = rnorm(20, 1), d = rnorm(100, 5))
lapply(x, mean)
sapply(x, mean)



### apply: usually used to evaluate a function (anonymous one)
x <- matrix(rnorm(200), 20, 10)
apply(x, 2, mean)   #2：保留列，压缩行
apply(x, 1, sum)    #1: 保留行，压缩列

# col/row sums and means
#rowSums = apply(x, 1, sum), etc.

apply(x, 1, quantile, probs = c(0.25, 0.75))   
    #quantile：可能需要设default（这里不用）后面的probs是它的argument
    #probs：每一列会返回0.25和0.75分位数

a <- array(rnorm(2 * 2 * 10), c(2 *2 *10))   #2*2*10 三维阵？
apply(a, c(1, 2), mean)   #压缩第三个维度
rowmeans(a, dims = 2)   #同上



### mapply: Multiple lists, like a for loope
list(rep(1:4), rep(2, 3), rep(3,2), rep(4,1))
mapply(rep, 1:4, 4:1)   #两行代码是相同的，mapply更简洁，1:4是数字，4:1是重复次数

noise <- function(n, mean, sd) {
  rnorm(n, mean, sd)
}
noise(5, 1, 2)
noise(1:5, 1:5, 2)   #产生5个rnorm，不能正确得出从1到5的5组random normal

noise <- function(n, mean, sd) {
  mapply(noise, 1:5, 1:5, 2)
}



### tapply: used over subsets of a vector
x <- c(rnorm(10), runif(10), rnorm(10, 1))
f <- gl(3, 10) #1-3数字，出现10次
f

tapply(x, f, mean) #list
tapply(x, f, mean, simplify = TRUE) #vector



### split: 分组，后面可以接lapply等
x <- c(rnorm(10), runif(10), rnorm(10, 1))
f <- gl(3, 10) #1-3数字，出现10次
split(x, f)

lapply(split(x, f), mean)   #常用lapply和split结合

#splitting dataframe
library(datasets)
head(airquality)

a <- split(airquality, airquality$Month)
lapply(a, function(x) colMeans(x[, c("Ozone", "Solar.R", "Wind")]))
  #用colMean求列的平均值，返回list
sapply(a, function(x) colMeans(x[, c("Ozone", "Solar.R", "Wind")]))
  #sapply返回了一个矩阵
sapply(a, function(x) colMeans(x[, c("Ozone", "Solar.R", "Wind")], na.rm = TRUE))
  #加na.rm清除缺失值

#splitting more than one level
x <- rnorm(10)
f1 <- gl(2, 5) 
f2 <- gl(5, 2) 

interaction(f1, f2)   #两个变量结合

str(split(x, list(f1, f2)))   #split后自动结合了f1, f2，不需要interaction

str(split(x, list(f1, f2), drop = TRUE))   #drop empty level





### Debugging Tools
# warning
log(-1)

printmessage <- function(x) {
  if (x > 0)
    print("x is greater than zero")
  else
    print("x is less than or equal to zero")
  invisible(x)   # no auto printing x 
}

printmessage2 <- function(x) {
  if(is.na(x))
    print("x is a missing value")
  else if(x > 0)
    print("x is greater than zero")
  else
    print("x is less than or equal to zero")
  invisible(x)
}
x <- log(-1)
printmessage2(x)


### traceback: easy for communication
lm(y - x)  #错误于eval(mf, parent.frame()): 找不到对象'y'
traceback()   
# traceback()
# 4: stats::model.frame(formula = y - x, drop.unused.levels = TRUE)
# 3: eval(mf, parent.frame())
# 2: eval(mf, parent.frame())
# 1: lm(y - x)


### debug: 
debug(lm)   # openbrowser for traceback
lm(y - x)
# 一直输入n，debug会一行一行查找问题


### recover:
options(error = recover)
read.csv("nosuchfile")  #用一个不存在的csv，打开了一个菜单123，可以选择




### SWIRL Excercises: two sessions
library(swirl)




### Quiz 
library(datasets)
data(iris)
?iris

# what is the mean of 'Sepal.Length' for the species virginica
lapply(split(iris$Sepal.Length, iris$Species), mean)

# returns a vector of the means of the variables 'Sepal.Length', 'Sepal.Width', 'Petal.Length', and 'Petal.Width'
a2 <- apply(iris[, 1:4], 2, mean)
a2


library(datasets)
data(mtcars)
?mtcars

# the average of mpg by number of cyl
sapply(split(mtcars$mpg, mtcars$cyl), mean)
tapply(mtcars$mpg, mtcars$cyl, mean)
with(mtcars, tapply(mpg, cyl, mean))  #with保证mean在mtcars环境中执行


# the absolute difference between the average hp of 4-cylinder cars and 8 cylinder cars
b <- tapply(mtcars$hp, mtcars$cyl, mean)
b
ad <- abs(b[1] - b[3])
ad


# debugging questions
debug(ls)
ls

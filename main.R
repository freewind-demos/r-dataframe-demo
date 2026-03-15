# R 语言数据框操作演示

# 创建数据框
cat("=== 创建数据框 ===\n")
df <- data.frame(
  name = c("Alice", "Bob", "Carol", "David"),
  age = c(25, 30, 35, 28),
  score = c(85, 92, 78, 90)
)
print(df)

# 查看结构
cat("\n=== 查看结构 ===\n")
str(df)

# 查看维度
cat("\n=== 查看维度 ===\n")
cat("Rows:", nrow(df), "\n")
cat("Cols:", ncol(df), "\n")

# 访问列
cat("\n=== 访问列 ===\n")
cat("Names:", df$name, "\n")
cat("Ages:", df$age, "\n")

# 访问单元格
cat("\n=== 访问单元格 ===\n")
cat("df[1, 2]:", df[1, 2], "\n")
cat("df$score[3]:", df$score[3], "\n")

# 添加列
cat("\n=== 添加列 ===\n")
df$passed <- df$score >= 80
print(df)

# 筛选行
cat("\n=== 筛选行 ===\n")
passed_students <- df[df$passed == TRUE, ]
print(passed_students)

# 排序
cat("\n=== 排序 ===\n")
sorted <- df[order(df$score, decreasing = TRUE), ]
print(sorted)

# 数据统计
cat("\n=== 数据统计 ===\n")
cat("Mean score:", mean(df$score), "\n")
cat("Max score:", max(df$score), "\n")
cat("Min score:", min(df$score), "\n")

# 汇总
cat("\n=== 汇总 ===\n")
summary(df)

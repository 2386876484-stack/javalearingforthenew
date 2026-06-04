# ============================================================
# JavaSprint 后端 Dockerfile (多阶段构建)
# ============================================================

# ---- Stage 1: Maven 编译 ----
FROM maven:3.9-eclipse-temurin-17-alpine AS builder
WORKDIR /app
COPY pom.xml .
# 提前下载依赖 (利用 Docker 缓存层)
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn clean package -DskipTests -B

# ---- Stage 2: 运行时 ----
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# 创建非 root 用户
RUN addgroup -g 1000 javasprint && adduser -u 1000 -G javasprint -D javasprint

COPY --from=builder /app/target/*.jar app.jar
RUN chown -R javasprint:javasprint /app

USER javasprint

EXPOSE 8080

# JVM 参数: 限制内存, 使用 G1GC
ENTRYPOINT ["java", \
    "-Xms256m", "-Xmx512m", \
    "-XX:+UseG1GC", \
    "-Djava.security.egd=file:/dev/./urandom", \
    "-jar", "app.jar"]

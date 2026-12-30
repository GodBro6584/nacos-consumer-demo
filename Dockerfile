# ========== 构建阶段 ==========
FROM registry.cn-hangzhou.aliyuncs.com/mse-test/liulei_study_repository:maven-jdk8 AS builder

WORKDIR /build
COPY . .
RUN mvn clean package -DskipTests

# ========== 运行阶段 ==========
FROM registry.cn-hangzhou.aliyuncs.com/mse-test/liulei_study_repository:maven-jdk8

USER root
RUN mkdir -p /home/cloudnative
WORKDIR /home/cloudnative

COPY --from=builder /build/target/nacos-consumer-demo-1.0-SNAPSHOT.jar ./nacos-consumer-demo-1.0-SNAPSHOT.jar

ENTRYPOINT ["java", "-jar", "nacos-consumer-demo-1.0-SNAPSHOT.jar"]

# Sử dụng môi trường Maven và Java 17 (Bạn có thể đổi số 17 thành 8 hoặc 11 tuỳ phiên bản máy bạn)
FROM maven:3.8.5-openjdk-24

# Khai báo thư mục làm việc bên trong server
WORKDIR /app

# Copy toàn bộ code từ GitHub vào server
COPY . .

# Build dự án (bỏ qua test)
RUN mvn clean install -DskipTests

# Mở cổng mạng
EXPOSE 8080

# Lệnh chạy ứng dụng Spring Boot
CMD ["mvn", "spring-boot:run"]
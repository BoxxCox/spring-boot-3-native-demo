# Using Oracle GraalVM for JDK 17
FROM container-registry.oracle.com/graalvm/native-image:17-ol8 AS builder

# Set the working directory to /build
WORKDIR /build

# Install tools required by Maven Wrapper
RUN microdnf install -y gzip glibc-langpack-en && microdnf clean all

# Copy the source code into the image for building
COPY . /build

RUN chmod +x ./mvnw

# Build
RUN ./mvnw --no-transfer-progress native:compile -Pnative

# The deployment Image
FROM container-registry.oracle.com/os/oraclelinux:8-slim

EXPOSE 8080

# Copy the native executable into the container
COPY --from=builder /build/target/spring-boot-3-native-demo /app

ENTRYPOINT ["/app"]
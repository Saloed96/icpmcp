FROM eclipse-temurin:21-jre-alpine

WORKDIR /app

# Копируем собранный jar
COPY build/libs/icpmcp-0.0.1-SNAPSHOT.jar /app/app.jar

# Создаём non-root пользователя
RUN addgroup -g 1001 -S appgroup && \
    adduser -S appuser -u 1001 -G appgroup

USER appuser

#EXPOSE 8080

# ВАЖНО: для STDIO не нужны порты
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
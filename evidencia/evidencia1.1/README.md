# Evidencia 1.1 — Línea base de disponibilidad (`catalog-service`)

## Qué se realizó
- Se ejecutó `catalog-service` (Quarkus) en modo desarrollo (`./mvnw quarkus:dev`) en el puerto `8080` sin patrones de resiliencia (`Timeout`, `Retry`, `Fallback`, `CircuitBreaker`).
- Se probaron `/v1/products` y los endpoints de salud (`/health`, `/ready`, `/live`).
- Se ejecutó `./test-availability.sh availability-baseline.txt` con 200 solicitudes para medir la línea base de disponibilidad, errores HTTP 500 y picos de latencia (~3 segundos).

## Qué se observa y cómo explicarlo
- El endpoint `/v1/products` mezcla respuestas exitosas (`200 OK` con `SUCCESS`), fallas simuladas de base de datos (`500 Internal Server Error`) y respuestas lentas (~3000 ms).
- `/live` indica si el proceso está vivo, mientras que `/ready` y `/health` reflejan el estado de disponibilidad/dependencia.
- Esta medición sirve como punto de comparación antes de aplicar resiliencia en la clase 1.2 y despliegue en Kubernetes en la clase 1.3.

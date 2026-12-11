# Evidencia 1.2 — Patrones de resiliencia en `catalog-service`

## Qué se realizó
- Se agregaron `@Timeout(800)`, `@Retry(maxRetries = 2, delay = 150)`, `@CircuitBreaker(requestVolumeThreshold = 10, failureRatio = 0.7, delay = 5000)` y `@Fallback(fallbackMethod = "getCatalogFallback")` en `CatalogResource.java`, junto con `ThreadLocal` para rastrear intentos.
- Se ejecutaron 200 solicitudes con `./test-availability.sh resilience-sample.txt` y se compararon contra `availability-baseline.txt` de la clase 1.1.

## Qué se observa y cómo explicarlo
- `@Timeout(800)` corta las esperas largas (~3000 ms) para no bloquear el hilo indefinidamente.
- `@Retry` reintenta automáticamente ante fallos transitorios y `@Fallback` responde con `DEGRADED_CACHE` (`HTTP 200`) en lugar de devolver `HTTP 500` al cliente.
- `@CircuitBreaker` abre al acumular fallos y rechaza peticiones sin reintentar durante ~5 segundos (`OPEN` -> `HALF_OPEN` -> `CLOSED`), protegiendo el servicio y manteniendo disponibilidad cercana al 100%.

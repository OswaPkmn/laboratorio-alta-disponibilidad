# Evidencia 2.2 — Despliegue multiservicios con Health Checks y Rolling Updates

## Qué se realizó
- Se verificaron `catalog-service` e `inventory-service` en el clúster de Minikube (`Deployment` y `Service` tipo `ClusterIP`).
- Se validaron `startupProbe` (`/health/started`), `readinessProbe` (`/health/ready`) y `livenessProbe` (`/health/live`), además de la autorreparación al eliminar un Pod de `inventory-service`.
- Se compiló y publicó `oswapkmn/inventory-service:1.1.0`, se ejecutó el `RollingUpdate` (`maxSurge: 1`, `maxUnavailable: 0`), se consultó `/v1/inventory` y se comprobó el historial y reversión (`kubectl rollout undo`).

## Qué se observa y cómo explicarlo
- Los health probes permiten verificar arranque, disponibilidad para recibir tráfico y estado vivo del contenedor.
- La estrategia `RollingUpdate` reemplaza réplicas de forma gradual manteniendo disponibilidad continua, y el historial de revisiones permite revertir cambios rápidamente.

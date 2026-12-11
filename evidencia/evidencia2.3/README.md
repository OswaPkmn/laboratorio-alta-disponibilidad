# Evidencia 2.3 — Escalamiento automático con HPA en Kubernetes

## Qué se realizó
- Se habilitó `metrics-server` en Minikube y se aplicó `inventory-hpa` (`k8s/hpa.yaml`) sobre `Deployment/inventory-service` (`minReplicas: 2`, `maxReplicas: 6`, umbral de CPU al `50%`).
- Se ejecutó `inventory-load-gen` (`k8s/load-generator.yaml`) para generar carga concurrente y se monitorearon métricas (`kubectl top pods`), réplicas (`kubectl get pods`) y eventos (`kubectl describe hpa inventory-hpa`).

## Qué se observa y cómo explicarlo
- El HPA compara la utilización promedio de CPU contra las `requests` definidas en el contenedor (`100m`).
- Al superar el `50%` de uso, el controlador escala automáticamente el `ReplicaSet` hasta `maxReplicas: 6`, y al terminar la carga regresa las réplicas hacia `minReplicas: 2`.

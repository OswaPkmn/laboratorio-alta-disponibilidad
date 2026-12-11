# Evidencia 1.3 — Despliegue de `catalog-service` en Kubernetes

## Qué se realizó
- Se construyó y publicó la imagen `oswapkmn/catalog-service:1.0.0` en Docker Hub.
- Se actualizó `image` en `k8s/01-deployment.yaml` y se aplicaron `k8s/01-deployment.yaml` y `k8s/02-service.yaml` en el clúster local.
- Se verificaron el pod en estado `Running` (`1/1`), los eventos de Kubernetes y los endpoints `/v1/products`, `/health`, `/ready` y `/live` mediante `kubectl port-forward`.

## Qué se observa y cómo explicarlo
- El despliegue pasa de ser imperativo en Docker a declarativo en manifiestos YAML, delegando a Kubernetes la gestión del estado deseado y la comprobación automática de `/ready` y `/live`.
- El endpoint `/v1/products` responde `200 OK` (`SUCCESS` o `DEGRADED_CACHE`) y los endpoints de salud responden `UP` (con posibles `503` temporales en `/ready` cuando `catalog-database-check` reporta `DOWN`).

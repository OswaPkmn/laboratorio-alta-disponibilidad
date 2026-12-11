# Evidencia 2.1 — Inspección de arquitectura y componentes de Kubernetes

## Qué se realizó
- Se inspeccionaron los componentes del Control Plane en `kube-system` (`etcd`, `kube-apiserver`, `kube-scheduler`, `kube-controller-manager`, `kube-proxy`, `coredns`, `kindnet`, `metrics-server`, `storage-provisioner`).
- Se desplegó `core-demo-quarkus` (2 réplicas con `oswapkmn/catalog-service:1.0.0`) y se rastreó la secuencia de eventos (`ScalingReplicaSet`, `SuccessfulCreate`, `Scheduled`, `Pulling`, `Pulled`, `Created`, `Started`).
- Se validaron las IPs asignadas a cada Pod (`10.244.x.x`), la conectividad directa entre Pods sin NAT y la jerarquía `Deployment` -> `ReplicaSet` -> `Pods`.

## Qué se observa y cómo explicarlo
- El modelo declarativo reconcilia el estado deseado (2 réplicas) mediante la interacción entre `kube-apiserver`, controllers, `kube-scheduler` y `kubelet`.
- Cada Pod obtiene su propia IP en la red plana del clúster y permite comunicación directa punto a punto sin NAT.

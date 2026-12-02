# openchami

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: v0.2.1](https://img.shields.io/badge/AppVersion-v0.2.1-informational?style=flat-square)

A Helm chart for OpenCHAMI

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| oci://ghcr.io/osc/charts | database | 0.21.3 |
| oci://ghcr.io/osc/charts | osc-common | 0.20.0 |

## Usage

Define necessary values:

```yaml
global:
  oscServiceAccount: testuser
  imagePullSecret:
    password: SECRET
  ingress:
    host: testuser.k8.osc.edu
    hostAlias: testuser.osc.edu
  postgresql:
    auth:
      postgresPassword: secret
      password: secret
```

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| global.oscServiceAccount | string | `"openchami"` | The service account used by OSC deployments. |
| global.environment | string | `"production"` | The deployment's OSC environment |
| global.nodeSelectorRole | string | `"webservices"` | The nodeSelector role |
| global.imagePullSecret.create | bool | `true` | Create the image pull secret |
| global.imagePullSecret.name | string | `"osc-registry"` | image pull secret name |
| global.imagePullSecret.registry | string | `"docker-registry.osc.edu"` | OSC registry address |
| global.imagePullSecret.password | string | **required** | The image pull secret password for database images |
| global.ingress.host | string | **required** | Ingress host |
| global.ingress.hostAlias | string | **required** | Ingress host alias |
| global.auth | object | `{}` |  |
| global.storageClass | string | `"nfs-webservice"` | Storage class for persistence |
| global.imageRegistry | string | `"docker-registry.osc.edu"` | Global image registry |
| global.postgresql.auth.postgresPassword | string | `nil` | postgres password |
| global.postgresql.auth.password | string | `nil` | openwebui user password |
| commonLabels | object | Site specific labels | Common labels to apply to all openchami resources |
| database | object | `{}` |  |
| smd | object | `{"affinity":{},"containerPort":27779,"dbHost":"{{ printf \"%s.%s.svc.%s\" .Values.global.postgresql.fullnameOverride .Release.Namespace .Values.clusterDomain }}","dbName":"{{ .Values.global.postgresql.auth.database }}","dbOpts":"sslmode=disable","dbPassword":"{{ .Values.global.postgresql.auth.password }}","dbPort":"5432","dbUser":"{{ .Values.global.postgresql.auth.username }}","image":{"pullPolicy":"IfNotPresent","registry":"ghcr.io","repository":"openchami/smd","tag":"v2.20.5"},"imagePullSecrets":[{"name":"{{ .Values.global.imagePullSecret.name }}"}],"initContainer":{"resources":{"limits":{"cpu":1,"memory":"512Mi"},"requests":{"cpu":"500m","memory":"256Mi"}}},"livenessProbe":{"failureThreshold":6,"periodSeconds":5,"timeoutSeconds":5},"nodeSelector":{"{{ include \"osc.common.nodeSelectorRoleKey\" . }}":""},"podSecurityContext":{"fsGroup":65534,"runAsGroup":65534,"runAsNonRoot":true,"runAsUser":65534},"readinessProbe":{"failureThreshold":6,"periodSeconds":5,"timeoutSeconds":5},"replicaCount":1,"resources":{"limits":{"cpu":4,"memory":"2Gi"},"requests":{"cpu":1,"memory":"512Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"privileged":false,"seccompProfile":{"type":"RuntimeDefault"}},"service":{"annotations":{"prometheus.io/probe_module":"http","prometheus.io/probe_path":"/hsm/v2/service/ready","prometheus.io/probe_scheme":"http"},"port":27779,"type":"ClusterIP"},"startupProbe":{"failureThreshold":6,"initialDelaySeconds":10,"periodSeconds":5,"timeoutSeconds":5},"tolerations":{}}` | SMD (Service Management Daemon) configuration |
| smd.dbHost | string | `"{{ printf \"%s.%s.svc.%s\" .Values.global.postgresql.fullnameOverride .Release.Namespace .Values.clusterDomain }}"` | Database host (defaults to postgresql service) |
| smd.dbPort | string | `"5432"` | Database port |
| smd.dbName | string | `"{{ .Values.global.postgresql.auth.database }}"` | Database name |
| smd.dbOpts | string | `"sslmode=disable"` | Database options (SSL mode) |
| smd.dbUser | string | `"{{ .Values.global.postgresql.auth.username }}"` | Database user |
| smd.dbPassword | string | **required** | Database password (required) |
| smd.replicaCount | int | `1` | Number of replicas |
| smd.image.registry | string | `"ghcr.io"` | Image registry |
| smd.image.repository | string | `"openchami/smd"` | Image repository (relative to registry) |
| smd.image.tag | string | `"v2.20.5"` | Image tag |
| smd.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| smd.imagePullSecrets | list | `[{"name":"{{ .Values.global.imagePullSecret.name }}"}]` | Image pull secrets for SMD |
| smd.containerPort | int | `27779` | Container port |
| smd.resources | object | `{"limits":{"cpu":4,"memory":"2Gi"},"requests":{"cpu":1,"memory":"512Mi"}}` | Resources for the main smd container |
| smd.initContainer | object | `{"resources":{"limits":{"cpu":1,"memory":"512Mi"},"requests":{"cpu":"500m","memory":"256Mi"}}}` | Resources for the smd-init initContainer |
| smd.podSecurityContext | object | Non-root setup | Pod security context for SMD |
| smd.securityContext | object | Non-root setup | Security context for SMD container |
| smd.startupProbe | object | `{"failureThreshold":6,"initialDelaySeconds":10,"periodSeconds":5,"timeoutSeconds":5}` | Startup probe configuration |
| smd.livenessProbe | object | `{"failureThreshold":6,"periodSeconds":5,"timeoutSeconds":5}` | Liveness probe configuration |
| smd.readinessProbe | object | `{"failureThreshold":6,"periodSeconds":5,"timeoutSeconds":5}` | Readiness probe configuration |
| smd.nodeSelector | object | Site specific values | Node selector for pod assignment |
| smd.affinity | object | `{}` | Affinity rules for pod scheduling |
| smd.tolerations | object | `{}` | Tolerations for pod scheduling |
| smd.service.type | string | `"ClusterIP"` | Service type |
| smd.service.port | int | `27779` | Service port |
| smd.service.annotations | object | site specific | Service annotations |
| ingress.className | string | `"nginx"` | Ingress class name |
| ingress.host | string | Site specific | Ingress host |
| ingress.tls | list | Site specific | Ingress TLS |
| ingress.annotations | object | Site specific | Ingress annotations |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| global.oscServiceAccount | string | `"openchami"` | The service account used by OSC deployments. |
| global.environment | string | `"production"` | The deployment's OSC environment |
| global.nodeSelectorRole | string | `"webservices"` | The nodeSelector role |
| global.imagePullSecret.create | bool | `true` | Create the image pull secret |
| global.imagePullSecret.name | string | `"osc-registry"` | image pull secret name |
| global.imagePullSecret.registry | string | `"docker-registry.osc.edu"` | OSC registry address |
| global.imagePullSecret.password | string | **required** | The image pull secret password for database images |
| global.ingress.host | string | **required** | Ingress host |
| global.ingress.hostAlias | string | **required** | Ingress host alias |
| global.auth | object | `{}` |  |
| global.storageClass | string | `"nfs-webservice"` | Storage class for persistence |
| global.imageRegistry | string | `"docker-registry.osc.edu"` | Global image registry |
| global.postgresql.auth.postgresPassword | string | `nil` | postgres password |
| global.postgresql.auth.password | string | `nil` | openwebui user password |
| commonLabels | object | Site specific labels | Common labels to apply to all openchami resources |
| database | object | `{}` |  |
| smd | object | `{"affinity":{},"containerPort":27779,"dbHost":"{{ printf \"%s.%s.svc.%s\" .Values.global.postgresql.fullnameOverride .Release.Namespace .Values.clusterDomain }}","dbName":"{{ .Values.global.postgresql.auth.database }}","dbOpts":"sslmode=disable","dbPassword":"{{ .Values.global.postgresql.auth.password }}","dbPort":"5432","dbUser":"{{ .Values.global.postgresql.auth.username }}","image":{"pullPolicy":"IfNotPresent","registry":"ghcr.io","repository":"openchami/smd","tag":"v2.20.5"},"imagePullSecrets":[{"name":"{{ .Values.global.imagePullSecret.name }}"}],"initContainer":{"resources":{"limits":{"cpu":1,"memory":"512Mi"},"requests":{"cpu":"500m","memory":"256Mi"}}},"livenessProbe":{"failureThreshold":6,"periodSeconds":5,"timeoutSeconds":5},"nodeSelector":{"{{ include \"osc.common.nodeSelectorRoleKey\" . }}":""},"podSecurityContext":{"fsGroup":65534,"runAsGroup":65534,"runAsNonRoot":true,"runAsUser":65534},"readinessProbe":{"failureThreshold":6,"periodSeconds":5,"timeoutSeconds":5},"replicaCount":1,"resources":{"limits":{"cpu":4,"memory":"2Gi"},"requests":{"cpu":1,"memory":"512Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"privileged":false,"seccompProfile":{"type":"RuntimeDefault"}},"service":{"annotations":{"prometheus.io/probe_module":"http","prometheus.io/probe_path":"/hsm/v2/service/ready","prometheus.io/probe_scheme":"http"},"port":27779,"type":"ClusterIP"},"startupProbe":{"failureThreshold":6,"initialDelaySeconds":10,"periodSeconds":5,"timeoutSeconds":5},"tolerations":{}}` | SMD (Service Management Daemon) configuration |
| smd.dbHost | string | `"{{ printf \"%s.%s.svc.%s\" .Values.global.postgresql.fullnameOverride .Release.Namespace .Values.clusterDomain }}"` | Database host (defaults to postgresql service) |
| smd.dbPort | string | `"5432"` | Database port |
| smd.dbName | string | `"{{ .Values.global.postgresql.auth.database }}"` | Database name |
| smd.dbOpts | string | `"sslmode=disable"` | Database options (SSL mode) |
| smd.dbUser | string | `"{{ .Values.global.postgresql.auth.username }}"` | Database user |
| smd.dbPassword | string | **required** | Database password (required) |
| smd.replicaCount | int | `1` | Number of replicas |
| smd.image.registry | string | `"ghcr.io"` | Image registry |
| smd.image.repository | string | `"openchami/smd"` | Image repository (relative to registry) |
| smd.image.tag | string | `"v2.20.5"` | Image tag |
| smd.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| smd.imagePullSecrets | list | `[{"name":"{{ .Values.global.imagePullSecret.name }}"}]` | Image pull secrets for SMD |
| smd.containerPort | int | `27779` | Container port |
| smd.resources | object | `{"limits":{"cpu":4,"memory":"2Gi"},"requests":{"cpu":1,"memory":"512Mi"}}` | Resources for the main smd container |
| smd.initContainer | object | `{"resources":{"limits":{"cpu":1,"memory":"512Mi"},"requests":{"cpu":"500m","memory":"256Mi"}}}` | Resources for the smd-init initContainer |
| smd.podSecurityContext | object | Non-root setup | Pod security context for SMD |
| smd.securityContext | object | Non-root setup | Security context for SMD container |
| smd.startupProbe | object | `{"failureThreshold":6,"initialDelaySeconds":10,"periodSeconds":5,"timeoutSeconds":5}` | Startup probe configuration |
| smd.livenessProbe | object | `{"failureThreshold":6,"periodSeconds":5,"timeoutSeconds":5}` | Liveness probe configuration |
| smd.readinessProbe | object | `{"failureThreshold":6,"periodSeconds":5,"timeoutSeconds":5}` | Readiness probe configuration |
| smd.nodeSelector | object | Site specific values | Node selector for pod assignment |
| smd.affinity | object | `{}` | Affinity rules for pod scheduling |
| smd.tolerations | object | `{}` | Tolerations for pod scheduling |
| smd.service.type | string | `"ClusterIP"` | Service type |
| smd.service.port | int | `27779` | Service port |
| smd.service.annotations | object | site specific | Service annotations |
| ingress.className | string | `"nginx"` | Ingress class name |
| ingress.host | string | Site specific | Ingress host |
| ingress.tls | list | Site specific | Ingress TLS |
| ingress.annotations | object | Site specific | Ingress annotations |

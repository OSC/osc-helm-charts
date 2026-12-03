# openchami

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: v0.2.1](https://img.shields.io/badge/AppVersion-v0.2.1-informational?style=flat-square)

A Helm chart for OpenCHAMI

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| treydock |  |  |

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
    host: openchami.k8.example.com
    hostAlias: openchami.example.com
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
| smd.dbHost | string | Site specific | Database host (defaults to postgresql service) |
| smd.dbPort | string | `"5432"` | Database port |
| smd.dbName | string | Site specific | Database name |
| smd.dbOpts | string | `"sslmode=disable"` | Database options (SSL mode) |
| smd.dbUser | string | Site specific | Database user |
| smd.dbPassword | string | **required** | Database password (required) |
| smd.jwksUrl | string | `"http://tokensmith:{{ .Values.tokensmith.service.port }}/.well-known/jwks.json"` | auth JWKS URL |
| smd.authBackend | string | `"tokensmith"` | auth backend |
| smd.authIssuer | string | tokensmith service | auth issuer |
| smd.authAudiences | string | `"smd"` | auth audiences |
| smd.replicaCount | int | `1` | Number of replicas |
| smd.image.registry | string | `"ghcr.io"` | Image registry |
| smd.image.repository | string | Site specific | Image repository (relative to registry) |
| smd.image.tag | string | `"v2.20.5-osc-r0"` | Image tag |
| smd.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| smd.imagePullSecrets | list | Site specific | Image pull secrets for SMD |
| smd.containerPort | int | `27779` | Container port |
| smd.resources.limits.cpu | int | `4` | smd cpu limit |
| smd.resources.limits.memory | string | `"2Gi"` | smd memory limit |
| smd.resources.requests.cpu | int | `1` | smd cpu request |
| smd.resources.requests.memory | string | `"512Mi"` | smd memory request |
| smd.initContainer.resources.limits.cpu | int | `1` | smd init cpu limit |
| smd.initContainer.resources.limits.memory | string | `"512Mi"` | smd init memory limit |
| smd.initContainer.resources.requests.cpu | string | `"500m"` | smd init cpu request |
| smd.initContainer.resources.requests.memory | string | `"256Mi"` | smd init memory request |
| smd.podSecurityContext | object | Non-root setup | Pod security context for SMD |
| smd.securityContext | object | Non-root setup | Security context for SMD container |
| smd.startupProbe | object | Site specific | Startup probe configuration |
| smd.livenessProbe | object | Site specific | Liveness probe configuration |
| smd.readinessProbe | object | Site specific | Readiness probe configuration |
| smd.nodeSelector | object | Site specific values | Node selector for pod assignment |
| smd.affinity | object | `{}` | Affinity rules for pod scheduling |
| smd.tolerations | object | `{}` | Tolerations for pod scheduling |
| smd.service.type | string | `"ClusterIP"` | Service type |
| smd.service.port | int | `27779` | Service port |
| smd.service.annotations | object | site specific | Service annotations |
| smd.networkPolicy.enable | bool | `true` | Enable the smd network policy |
| ingress.className | string | `"nginx"` | Ingress class name |
| ingress.host | string | Site specific | Ingress host |
| ingress.tls | list | Site specific | Ingress TLS |
| ingress.annotations | object | Site specific | Ingress annotations |
| tokensmith.replicaCount | int | `1` | Number of replicas |
| tokensmith.image.registry | string | `"ghcr.io"` | Image registry |
| tokensmith.image.repository | string | Site specific | Image repository (relative to registry) |
| tokensmith.image.tag | string | `"v0.4.1-osc-r0"` | Image tag |
| tokensmith.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| tokensmith.imagePullSecrets | list | Site specific | Image pull secrets for tokensmith |
| tokensmith.deploymentLabels | object | Site specific | Tokensmith deployment labels |
| tokensmith.containerPort | int | `8080` | Container port |
| tokensmith.resources.limits.cpu | int | `4` | tokensmith cpu limit |
| tokensmith.resources.limits.memory | string | `"2Gi"` | tokensmith memory limit |
| tokensmith.resources.requests.cpu | int | `1` | tokensmith cpu request |
| tokensmith.resources.requests.memory | string | `"512Mi"` | tokensmith memory request |
| tokensmith.podSecurityContext | object | Non-root setup | Pod security context for tokensmith |
| tokensmith.securityContext | object | Non-root setup | Security context for tokensmith container |
| tokensmith.startupProbe | object | Site specific | Startup probe configuration |
| tokensmith.livenessProbe | object | Site specific | Liveness probe configuration |
| tokensmith.readinessProbe | object | Site specific | Readiness probe configuration |
| tokensmith.nodeSelector | object | Site specific values | Node selector for pod assignment |
| tokensmith.affinity | object | `{}` | Affinity rules for pod scheduling |
| tokensmith.tolerations | object | `{}` | Tolerations for pod scheduling |
| tokensmith.issuer | string | The tokensmith service | TokenSmith issuer URL |
| tokensmith.clusterId | string | `"demo-cluster"` | TokenSmith cluster ID |
| tokensmith.openchamiId | string | `"demo-openchami"` | TokenSmith OpenCHAMI ID |
| tokensmith.configDir | string | `"/etc/tokensmith"` | TokenSmith config directory |
| tokensmith.config | string | /etc/tokensmith/config.json | TokenSmith config file path |
| tokensmith.dataDir | string | `"/tokensmith/data"` | TokenSmith data directory |
| tokensmith.oidcProvider | string | `""` | TokenSmith OIDC provider URL |
| tokensmith.oidcClaimPolicy | string | Site specific | TokenSmith OIDC claim policy |
| tokensmith.maxExchangeSessionLifetime | string | Site specific | Tokensmith max exchange session lifetime |
| tokensmith.oidcClientId | string | `""` | OIDC Client ID |
| tokensmith.oidcClientSecret | string | `""` | OIDC Client Secret |
| tokensmith.policyRules | list | `[]` | TokenSmith policy rules |
| tokensmith.groupingRules | list | Site specific | TokenSmith grouping rules |
| tokensmith.extraEnvFrom | list | Site specific | Additional envFrom data |
| tokensmith.groupScopes | object | `{"admin":["admin","write","read"],"operator":["write","read"],"user":["read"],"viewer":["read"]}` | Group scopes configuration for tokensmith.json |
| tokensmith.persistence.enable | bool | `true` | Enable persistence |
| tokensmith.persistence.storageClass | string | Site specific | Storage class |
| tokensmith.persistence.accessMode | string | `"ReadWriteMany"` | Access mode |
| tokensmith.persistence.size | string | `"1Gi"` | Storage size |
| tokensmith.service.type | string | `"ClusterIP"` | Service type |
| tokensmith.service.port | int | `8080` | Service port |
| tokensmith.service.annotations | object | site specific | Service annotations |
| tokensmith.networkPolicy.enable | bool | `true` | Enable the tokensmith network policy |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.14.2](https://github.com/norwoodj/helm-docs/releases/v1.14.2)

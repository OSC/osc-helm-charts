# openchami

![Version: 0.1.2](https://img.shields.io/badge/Version-0.1.2-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: v0.2.1](https://img.shields.io/badge/AppVersion-v0.2.1-informational?style=flat-square)

A Helm chart for OpenCHAMI

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| treydock |  |  |

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| oci://ghcr.io/osc/charts | database | 0.22.1 |
| oci://ghcr.io/osc/charts | osc-common | 0.20.0 |

## Usage

### Install

```
helm upgrade openchami oci://ghcr.io/osc/charts/openchami --install -n openchami -f <values>
```

### Required values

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

### Enable mTLS and HTTPS

The following is changed

* SMD listens in HTTPS
* Tokensmith listens on HTTPS and supports service mTLS
* metadata-service uses mTLS to communicate with tokensmith
* All services use https:// to access SMD and Tokensmith

**Requires cert-manager**

```
mtls:
  enable: true
```

If using Stakater Reloader, set the following:

```
smd:
  deploymentAnnotations:
    secret.reloader.stakater.com/reload: smd-mtls-tls
tokensmith:
  deploymentAnnotations:
    secret.reloader.stakater.com/reload: tokensmith-mtls-tls
```

### Define image pull secrets

A global deployment wide image pull secret can be defined:

```
global:
  imagePullSecrets:
    - <secret>
```

Each service also supports a service-specific image pull secret at `<service>.imagePullSecrets` with the same array of strings format.

### Tokensmith break-glass admin token

Enable the admin token logic:

```
tokensmith:
  enableLocalUserMint: true
  localUserSubject: admin@<domain>
```

The token can be accessed using a command such as:

```
kubectl get secret tokensmith-admin-token -n <namespace> -o jsonpath='{.data.access-token}' | base64 -d
```

## Values

### OSC Global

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
| global.postgresql.auth.postgresPassword | string | `nil` | postgres password |
| global.postgresql.auth.password | string | `nil` | smd user password |

### Common/Global

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| global.storageClass | string | Site specific | Storage class for persistence |
| global.imageRegistry | string | Site specific | Global image registry |
| global.imagePullSecrets | list | Site specific | Global image pull secret names |
| commonLabels | object | Site specific labels | Common labels to apply to all openchami resources |

### smd

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| smd.dbHost | string | Site specific | Database host (defaults to postgresql service) |
| smd.dbPort | string | `"5432"` | Database port |
| smd.dbName | string | Site specific | Database name |
| smd.dbOpts | string | `"sslmode=disable"` | Database options (SSL mode) |
| smd.dbUser | string | Site specific | Database user |
| smd.dbPassword | string | **required** | Database password (required) |
| smd.authBackend | string | `"tokensmith"` | auth backend |
| smd.authAudiences | string | `"smd"` | auth audiences |
| smd.authzMode | string | `"off"` | authz mode |
| smd.authzPolicy | string | Default from SMD policy.csv | authz policy |
| smd.authzGrouping | string | `""` | authz grouping |
| smd.authzModel | string | Default from SMD model.conf | authz model |
| smd.extraEnv | list | `[]` | Additional env settings |
| smd.extraEnvConfigs | object | `{}` | Additional configs for the env ConfigMap |
| smd.extraArgs | list | `[]` | Additional command args |
| smd.replicaCount | int | `1` | Number of replicas |
| smd.image.registry | string | `"ghcr.io"` | Image registry |
| smd.image.repository | string | `"openchami/smd"` | Image repository (relative to registry) |
| smd.image.tag | string | `"v2.20.5-osc-r2"` | Image tag |
| smd.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| smd.imagePullSecrets | list | `[]` | Image pull secrets for SMD, can also set in global.imagePullSecrets |
| smd.deploymentAnnotations | object | `{}` | smd deployment annotations |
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
| smd.ingress.annotations | object | site specific | smd ingress annotations |
| smd.networkPolicy.enable | bool | `true` | Enable the smd network policy |

### ingress

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| ingress.className | string | `"nginx"` | Ingress class name |
| ingress.host | string | Site specific | Ingress host |
| ingress.tls | list | Site specific | Ingress TLS |
| ingress.annotations | object | Site specific | Ingress annotations |
| ingress.commonAnnotations | object | Site specific | Ingress annotations for all Ingress resources |

### tokensmith

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| tokensmith.replicaCount | int | `1` | Number of replicas |
| tokensmith.image.registry | string | `"ghcr.io"` | Image registry |
| tokensmith.image.repository | string | `"openchami/tokensmith"` | Image repository (relative to registry) |
| tokensmith.image.tag | string | `"v0.4.2-osc-r3"` | Image tag |
| tokensmith.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| tokensmith.imagePullSecrets | list | `[]` | Image pull secrets for tokensmith, can also set in global.imagePullSecrets |
| tokensmith.deploymentLabels | object | Site specific | Tokensmith deployment labels |
| tokensmith.deploymentAnnotations | object | `{}` | Tokensmith deployment annotations |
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
| tokensmith.clusterId | string | Site specific | TokenSmith cluster ID |
| tokensmith.openchamiId | string | Site specific | TokenSmith OpenCHAMI ID |
| tokensmith.configDir | string | `"/etc/tokensmith"` | TokenSmith config directory |
| tokensmith.config | string | /etc/tokensmith/config.json | TokenSmith config file path |
| tokensmith.oidcProvider | string | `""` | TokenSmith OIDC provider URL |
| tokensmith.oidcClaimPolicy | string | Site specific | TokenSmith OIDC claim policy |
| tokensmith.maxExchangeSessionLifetime | string | Site specific | Tokensmith max exchange session lifetime |
| tokensmith.refreshSkewSec | int | `300` | TokenSmith refresh skew (seconds) |
| tokensmith.oidcClientId | string | `""` | OIDC Client ID |
| tokensmith.oidcClientSecret | string | `""` | OIDC Client Secret |
| tokensmith.enableLocalUserMint | bool | `false` | Enable local user token minting |
| tokensmith.localUserSubject | string | `"admin@example.com"` | Local user subject |
| tokensmith.extraEnv | list | `[]` | Additional env settings |
| tokensmith.extraEnvConfigs | object | `{}` | Additional configs for the env ConfigMap |
| tokensmith.extraEnvFrom | list | Site specific | Additional envFrom data |
| tokensmith.groupScopes | object | `{"admin":["admin","write","read"],"operator":["write","read"],"user":["read"],"viewer":["read"]}` | Group scopes configuration for tokensmith.json |
| tokensmith.persistence.enable | bool | `true` | Enable persistence |
| tokensmith.persistence.storageClass | string | Site specific | Storage class |
| tokensmith.persistence.accessMode | string | `"ReadWriteMany"` | Access mode |
| tokensmith.persistence.size | string | `"1Gi"` | Storage size |
| tokensmith.service.type | string | `"ClusterIP"` | Service type |
| tokensmith.service.port | int | `8080` | Service port |
| tokensmith.service.annotations | object | site specific | Service annotations |
| tokensmith.ingress.annotations | object | site specific | tokensmith ingress annotations |
| tokensmith.networkPolicy.enable | bool | `true` | Enable the tokensmith network policy |

### boot-service

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| bootService.enable | bool | `true` | Enable boot-service |
| bootService.replicaCount | int | `1` | Number of replicas |
| bootService.image.registry | string | `"ghcr.io"` | Image registry |
| bootService.image.repository | string | `"openchami/boot-service"` | Image repository (relative to registry) |
| bootService.image.tag | string | `"v0.4.0-osc-r0"` | Image tag |
| bootService.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| bootService.imagePullSecrets | list | `[]` | Image pull secrets for boot-service, can also set in global.imagePullSecrets |
| bootService.containerPort | int | `8080` | Container port |
| bootService.host | string | `"0.0.0.0"` | Host/IP address to bind to |
| bootService.readTimeout | int | `30` | HTTP request read timeout (seconds) |
| bootService.writeTimeout | int | `30` | HTTP request write timeout (seconds) |
| bootService.idleTimeout | int | `120` | HTTP connection idle timeout (seconds) |
| bootService.authEnabled | bool | Site specific | Enable authentication |
| bootService.enableMetrics | bool | Site specific | Enable metrics |
| bootService.enableLegacyApi | bool | `false` | Enable legacy BSS-compatible boot API |
| bootService.metricsPort | int | `9090` | Metrics port |
| bootService.storageType | string | `"file"` | Storage type (file or database) |
| bootService.hsmSyncEnabled | bool | `true` | Enable HSM sync |
| bootService.hsmSyncInterval | int | `5` | HSM sync interval (minutes) |
| bootService.authzMode | string | `"off"` | authz mode |
| bootService.authzPolicy | string | Default from boot-service policy.csv | authz policy |
| bootService.authzGrouping | string | Default from boot-service grouping.csv | authz grouping |
| bootService.authzModel | string | Default from boot-service model.conf | authz model |
| bootService.extraEnv | list | `[]` | Additional env settings |
| bootService.extraEnvConfigs | object | `{}` | Additional configs for the env ConfigMap |
| bootService.resources.limits.cpu | int | `2` | boot-service cpu limit |
| bootService.resources.limits.memory | string | `"1Gi"` | boot-service memory limit |
| bootService.resources.requests.cpu | string | `"500m"` | boot-service cpu request |
| bootService.resources.requests.memory | string | `"256Mi"` | boot-service memory request |
| bootService.podSecurityContext | object | Non-root setup | Pod security context for boot-service |
| bootService.securityContext | object | Non-root setup | Security context for boot-service container |
| bootService.startupProbe | object | Site specific | Startup probe configuration |
| bootService.livenessProbe | object | Site specific | Liveness probe configuration |
| bootService.readinessProbe | object | Site specific | Readiness probe configuration |
| bootService.initContainer.resources.limits.cpu | int | `1` | boot-service init cpu limit |
| bootService.initContainer.resources.limits.memory | string | `"256Mi"` | boot-service init memory limit |
| bootService.initContainer.resources.requests.cpu | string | `"100m"` | boot-service init cpu request |
| bootService.initContainer.resources.requests.memory | string | `"64Mi"` | boot-service init memory request |
| bootService.nodeSelector | object | Site specific values | Node selector for pod assignment |
| bootService.affinity | object | `{}` | Affinity rules for pod scheduling |
| bootService.tolerations | object | `{}` | Tolerations for pod scheduling |
| bootService.service.type | string | `"ClusterIP"` | Service type |
| bootService.service.port | int | `8080` | Service port |
| bootService.service.annotations | object | site specific | Service annotations |
| bootService.metrics.service.type | string | `"ClusterIP"` | metrics Service type |
| bootService.metrics.service.annotations | object | site specific | metric service annotations |
| bootService.metrics.serviceMonitor.enable | bool | `true` | Enable the boot-service ServiceMonitor |
| bootService.metrics.serviceMonitor.relabelings | list | `[]` | ServiceMonitor relabelings |
| bootService.metrics.serviceMonitor.metricRelabelings | list | `[]` | ServiceMonitor metricRelabelings |
| bootService.networkPolicy.enable | bool | `true` | Enable the boot-service network policy |
| bootService.persistence.enable | bool | `true` | Enable persistence |
| bootService.persistence.storageClass | string | Site specific | Storage class |
| bootService.persistence.accessMode | string | `"ReadWriteMany"` | Access mode |
| bootService.persistence.size | string | `"1Gi"` | Storage size |

### metadata-service

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| metadataService.enable | bool | `true` | Enable metadata-service |
| metadataService.replicaCount | int | `1` | Number of replicas |
| metadataService.image.registry | string | `"ghcr.io"` | Image registry |
| metadataService.image.repository | string | `"openchami/metadata-service"` | Image repository (relative to registry) |
| metadataService.image.tag | string | `"v0.2.2-osc-r3"` | Image tag |
| metadataService.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| metadataService.imagePullSecrets | list | `[]` | Image pull secrets for metadata-service, can also set in global.imagePullSecrets |
| metadataService.containerPort | int | `8080` | Container port |
| metadataService.host | string | `"0.0.0.0"` | Host/IP address to bind to |
| metadataService.readTimeout | int | `15` | HTTP request read timeout (seconds) |
| metadataService.writeTimeout | int | `15` | HTTP request write timeout (seconds) |
| metadataService.idleTimeout | int | `60` | HTTP connection idle timeout (seconds) |
| metadataService.enableMetrics | bool | Site specific | Enable metrics |
| metadataService.metricsPort | int | `9090` | Metrics port |
| metadataService.smdSyncEnabled | bool | `true` | Enable SMD sync |
| metadataService.smdSyncInterval | int | `60` | SMD sync interval (seconds) |
| metadataService.wireguardServer | string | `""` | WireGuard server address (CIDR format, e.g., 100.97.0.1/16) |
| metadataService.wireguardStateFile | string | `"/app/data/wireguard/state.yaml"` | WireGuard state file path |
| metadataService.wireguardOnly | bool | `false` | Restrict access to WireGuard network only |
| metadataService.extraEnv | list | `[]` | Additional env settings |
| metadataService.extraEnvConfigs | object | `{}` | Additional configs for the env ConfigMap |
| metadataService.resources.limits.cpu | int | `2` | metadata-service cpu limit |
| metadataService.resources.limits.memory | string | `"1Gi"` | metadata-service memory limit |
| metadataService.resources.requests.cpu | string | `"500m"` | metadata-service cpu request |
| metadataService.resources.requests.memory | string | `"256Mi"` | metadata-service memory request |
| metadataService.podSecurityContext | object | Non-root setup | Pod security context for metadata-service |
| metadataService.securityContext | object | Non-root setup | Security context for metadata-service container |
| metadataService.startupProbe | object | Site specific | Startup probe configuration |
| metadataService.livenessProbe | object | Site specific | Liveness probe configuration |
| metadataService.readinessProbe | object | Site specific | Readiness probe configuration |
| metadataService.initContainer.resources.limits.cpu | int | `1` | metadata-service init cpu limit |
| metadataService.initContainer.resources.limits.memory | string | `"256Mi"` | metadata-service init memory limit |
| metadataService.initContainer.resources.requests.cpu | string | `"100m"` | metadata-service init cpu request |
| metadataService.initContainer.resources.requests.memory | string | `"64Mi"` | metadata-service init memory request |
| metadataService.nodeSelector | object | Site specific values | Node selector for pod assignment |
| metadataService.affinity | object | `{}` | Affinity rules for pod scheduling |
| metadataService.tolerations | object | `{}` | Tolerations for pod scheduling |
| metadataService.service.type | string | `"ClusterIP"` | Service type |
| metadataService.service.port | int | `8080` | Service port |
| metadataService.service.annotations | object | site specific | Service annotations |
| metadataService.metrics.service.type | string | `"ClusterIP"` | metrics Service type |
| metadataService.metrics.service.annotations | object | site specific | metric service annotations |
| metadataService.metrics.serviceMonitor.enable | bool | `true` | Enable the metadata-service ServiceMonitor |
| metadataService.metrics.serviceMonitor.relabelings | list | `[]` | ServiceMonitor relabelings |
| metadataService.metrics.serviceMonitor.metricRelabelings | list | `[]` | ServiceMonitor metricRelabelings |
| metadataService.networkPolicy.enable | bool | `true` | Enable the metadata-service network policy |
| metadataService.persistence.enable | bool | `true` | Enable persistence |
| metadataService.persistence.storageClass | string | Site specific | Storage class |
| metadataService.persistence.accessMode | string | `"ReadWriteMany"` | Access mode |
| metadataService.persistence.size | string | `"1Gi"` | Storage size |

### coredhcp

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| coredhcp.enable | bool | `false` | Enable coredhcp |
| coredhcp.replicaCount | int | `1` | Number of replicas |
| coredhcp.image.registry | string | `"ghcr.io"` | Image registry |
| coredhcp.image.repository | string | `"openchami/coresmd"` | Image repository (relative to registry) |
| coredhcp.image.tag | string | `"v0.7.2"` | Image tag |
| coredhcp.image.pullPolicy | string | `"IfNotPresent"` | Image pull policy |
| coredhcp.imagePullSecrets | list | `[]` | Image pull secrets for coredhcp, can also set in global.imagePullSecrets |
| coredhcp.serverId | string | `"172.16.0.253"` | DHCP server ID |
| coredhcp.dns | list | `["1.1.1.1","8.8.8.8"]` | DNS servers |
| coredhcp.router | string | `"172.16.0.254"` | Router/gateway IP |
| coredhcp.netmask | string | `"255.255.255.0"` | Network mask |
| coredhcp.ipxeUriV6 | string | `"http://[fd00:100::254]:8081/bootscript"` | iPXE boot script URI (IPv6) |
| coredhcp.singlePort | bool | `false` | Single port mode for TFTP |
| coredhcp.domain | string | `""` | Domain suffix for hostnames |
| coredhcp.hostnameRules | list | nid, bmc and hostname defaults | Hostname rules |
| coredhcp.dhcpv6Enable | bool | `false` | Enable DHCPv6 |
| coredhcp.dhcpv6ServerId | string | `"LL 00:de:ad:be:ef:00"` | DHCPv6 server ID (DUID) |
| coredhcp.dhcpv6Dns | list | `["fd00:100::254","2001:4860:4860::8888"]` | DHCPv6 DNS servers |
| coredhcp.ipv4Start | string | `"172.16.0.156"` | IPv4 pool start address |
| coredhcp.ipv4End | string | `"172.16.0.200"` | IPv4 pool end address |
| coredhcp.resources.limits.cpu | int | `2` | coredhcp cpu limit |
| coredhcp.resources.limits.memory | string | `"1Gi"` | coredhcp memory limit |
| coredhcp.resources.requests.cpu | string | `"500m"` | coredhcp cpu request |
| coredhcp.resources.requests.memory | string | `"256Mi"` | coredhcp memory request |
| coredhcp.podSecurityContext | object | Non-root setup | Pod security context for coredhcp |
| coredhcp.securityContext | object | Non-root setup with NET_BIND_SERVICE capabilities | Security context for coredhcp container |
| coredhcp.nodeSelector | object | Site specific values | Node selector for pod assignment |
| coredhcp.affinity | object | `{}` | Affinity rules for pod assignment |
| coredhcp.tolerations | object | `{}` | Tolerations for pod assignment |
| coredhcp.service.type | string | `"LoadBalancer"` | Service type |
| coredhcp.service.loadBalancerClass | string | `"metallb.universe.tf/metallb"` | MetalLB load balancer class |
| coredhcp.service.loadBalancerIP | string | `"192.168.1.245"` | Optional: pin an IP from MetalLB's L2 pool |
| coredhcp.service.externalTrafficPolicy | string | `"Local"` | External traffic policy |
| coredhcp.service.annotations | object | site specific | Service annotations |
| coredhcp.networkPolicy.enable | bool | `true` | Enable the coredhcp network policy |

### mTLS

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| mtls.enable | bool | `false` | Enable mTLS for services |
| mtls.caDuration | string | `"87600h"` | CA certificate duration |
| mtls.caRenewBefore | string | `"8760h"` | CA renew before duration |
| mtls.caPrivateKeyAlgorithm | string | `"ECDSA"` | CA private key algorithm |
| mtls.caPrivateKeySize | int | `256` | CA private key size |
| mtls.certDuration | string | `"2160h"` | Workload certificate duration |
| mtls.certRenewBefore | string | `"360h"` | Workload cert renew before duration |

### backup

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| backup.enable | bool | `true` | Enable backup CronJob |
| backup.schedule | string | Every 6 hours | Backup schedule (cron format) |
| backup.concurrencyPolicy | string | `"Forbid"` | Concurrency policy for backup jobs |
| backup.successfulJobsHistoryLimit | int | `3` | Limit for successful backup job history |
| backup.failedJobsHistoryLimit | int | `1` | Limit for failed backup job history |
| backup.image | object | busybox:1.38.0 | Backup image |
| backup.image.registry | string | `"docker.io"` | backup image registry |
| backup.image.repository | string | `"busybox"` | backup image repository |
| backup.image.tag | string | `"1.38.0"` | Backup image tag |
| backup.image.pullPolicy | string | `"IfNotPresent"` | Backup image pull policy |
| backup.imagePullSecrets | list | `[]` | Image pull secrets for backup image, can also set in global.imagePullSecrets |
| backup.retentionDays | int | 14 copies | Retention period for backups (number of copies to keep) |
| backup.persistence.enable | bool | `true` | Enable backup persistence |
| backup.persistence.storageClass | string | Site specific | Storage class for backup PVC |
| backup.persistence.accessMode | string | `"ReadWriteMany"` | Access mode for backup PVC |
| backup.persistence.size | string | `"10Gi"` | Storage size for backup PVC |
| backup.resources.limits.cpu | int | `1` | backup cpu limit |
| backup.resources.limits.memory | string | `"512Mi"` | backup memory limit |
| backup.resources.requests.cpu | string | `"250m"` | backup cpu request |
| backup.resources.requests.memory | string | `"64Mi"` | backup memory request |
| backup.podSecurityContext | object | Non-root setup | Pod security context for backups |
| backup.securityContext | object | Non-root setup | Security context for backup container |
| backup.nodeSelector | object | Site specific values | Node selector for backup pod assignment |
| backup.affinity | object | `{}` | Affinity rules for backup pod scheduling |
| backup.tolerations | object | `{}` | Tolerations for backup pod scheduling |

### init

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| kubeInit.image.registry | string | `"docker.io"` | init image registry |
| kubeInit.image.repository | string | `"portainer/kubectl-shell"` | init image repository |
| kubeInit.image.tag | string | `"2.39.0"` | unit image tag |
| kubeInit.image.pullPolicy | string | `"IfNotPresent"` | Init image pull policy |
| kubeInit.imagePullSecrets | list | `[]` | Image pull secrets for init images, can also set in global.imagePullSecrets |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.14.2](https://github.com/norwoodj/helm-docs/releases/v1.14.2)

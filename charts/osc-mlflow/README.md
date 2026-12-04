# osc-mlflow

![Version: 0.3.2](https://img.shields.io/badge/Version-0.3.2-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 0.3.2](https://img.shields.io/badge/AppVersion-0.3.2-informational?style=flat-square)

A Helm chart for mlflow deployment at OSC

## OSC MLFlow Chart

This chart handles the OSC's deployment of MLFlow.

Components:

* Postgresql
* Silo
* MLFlow

## Usage

The following is the minimal values to deploy this chart:

```yaml
---
global:
  imagePullSecret:
    password: <webservices-read password>
  ingress:
    host: <Ingress host>
    hostAlias: <Ingress host alias>
    silo:
      api: <silo API host>
      console: <silo console host>
  postgresql:
    auth:
      postgresPassword: <postgres root password>
      username: <username>
      password: <postgres database password>
  silo:
    rootUser: <root user>
    rootPassword: <root user password>
    user: <mlflow silo user>
    password: <mlflow silo password>
  mlflow:
    auth:
      adminUsername: <username>
      adminPassword: <password>
      postgresql:
        username: <auth db username>
        password: <auth db password>

mlflow:
  flaskServerSecretKey: <flask password>
```

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://osc.github.io/osc-helm-charts | database | 0.21.3 |
| https://osc.github.io/osc-helm-charts | osc-common | 0.20.0 |
| https://osc.github.io/osc-helm-charts | osc-silo | 0.1.1 |
| oci://docker-registry.osc.edu/kubernetes | mlflow | 1.11.8-osc-r3 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| global.imagePullSecret.password | string | **required** | OSC registry password |
| global.ingress.host | string | **required** | mlflow ingress host |
| global.ingress.hostAlias | string | **required** | mlflow ingress host |
| global.ingress.silo.api | string | **required** | mlflow silo api ingress host |
| global.ingress.silo.console | string | **required** | mlflow silo console ingress host |
| global.postgresql.auth.username | string | `"mlflow"` | The postgresql mlflow username |
| global.postgresql.auth.password | string | `"changeme-mlflow"` | The postgresql mlflow password |
| global.postgresql.auth.postgresPassword | string | `"changeme-postgres"` | The postgres user password |
| global.silo.rootUser | string | `"mlflowadmin"` | The silo root user |
| global.silo.rootPassword | string | `"changeme-silo"` | The silo root password |
| global.silo.user | string | `"mlflow"` | The silo username for mlflow |
| global.silo.password | string | `"changeme"` | The silo password for mlflow |
| global.mlflow.auth.adminUsername | string | `"admin"` | The mlflow admin username |
| global.mlflow.auth.adminPassword | string | `"changeme-admin"` | The mlflow admin password |
| global.mlflow.auth.postgresql.username | string | `"mlflow-auth"` | The mlflow auth db username |
| global.mlflow.auth.postgresql.password | string | `"changeme-mlflow-auth"` | The mlflow auth db password |
| mlflow.image.repository | string | `"docker-registry.osc.edu/kubernetes/mlflow-tracking-server"` | mlflow image |
| mlflow.image.tag | string | `"3.18.0-11.3.1-20261119"` | mlflow image tag |
| mlflow.initContainers | list | `[{"command":["sh","-c","#!/bin/sh\nset -e\n\n# Generate auth-providers.json using environment variables\ncat > /etc/mlflow-auth-providers/auth-providers.json << EOF\n[\n  {\n    \"display_name\": \"OSC OIDC\",\n    \"type\": \"oidc\",\n    \"id\": \"default\",\n    \"interactive\": true,\n    \"discovery_url\": \"${OIDC_DISCOVERY_URL}\",\n    \"issuer\": \"${OIDC_ISSUER_URL}\",\n    \"client_id\": \"${OIDC_CLIENT_ID}\",\n    \"audience\": \"${OIDC_CLIENT_ID}\"\n  },\n  {\n    \"display_name\": \"kubernetes\",\n    \"type\": \"k8s\",\n    \"id\": \"k8s\",\n    \"issuer\": \"https://kubernetes.default.svc.cluster.local\",\n    \"jwks_uri\": \"https://kubernetes.default.svc/openid/v1/jwks\",\n    \"audience\": \"mlflow\",\n    \"namespace_allowlist\": \"${NAMESPACE}\",\n    \"in_cluster\": true\n  }\n]\nEOF\n\necho \"Generated auth-providers.json:\"\ncat /etc/mlflow-auth-providers/auth-providers.json\n"],"env":[{"name":"NAMESPACE","valueFrom":{"fieldRef":{"fieldPath":"metadata.namespace"}}},{"name":"OIDC_CLIENT_ID","valueFrom":{"secretKeyRef":{"key":"OIDC_CLIENT_ID","name":"{{ tpl .Values.global.auth.keycloakClient.secret.name . }}"}}},{"name":"OIDC_ISSUER_URL","valueFrom":{"secretKeyRef":{"key":"OIDC_ISSUER_URL","name":"{{ tpl .Values.global.auth.keycloakClient.secret.name . }}"}}},{"name":"OIDC_DISCOVERY_URL","valueFrom":{"configMapKeyRef":{"key":"OIDC_DISCOVERY_URL","name":"{{ tpl .Values.global.auth.keycloakClient.configMap.name . }}"}}}],"image":"{{ .Values.initImages.dbchecker.repository }}:{{ .Values.initImages.dbchecker.tag }}","imagePullPolicy":"{{ .Values.initImages.dbchecker.pullPolicy }}","name":"generate-auth-providers","resources":{"limits":{"cpu":"1000m","memory":"1Gi"},"requests":{"cpu":"500m","memory":"128Mi"}},"volumeMounts":[{"mountPath":"/etc/mlflow-auth-providers","name":"mlflow-auth-providers"}]}]` | Init container to generate auth-providers.json from OIDC environment variables |
| mlflow.initImages.dbchecker.repository | string | `"docker-registry.osc.edu/kubernetes/busybox"` | mlflow init image |
| mlflow.initImages.dbchecker.tag | string | `"1.38.0"` | mlflow init image tag |
| mlflow.flaskServerSecretKey | string | **required** | flask server secret key |
| mlflow.oidcAuth.redirectUri | string | global.ingress.hostAlias or global.ingress.host | mlflow redirect URI.  Set to `https://{{ .Values.global.ingress.host }}/callback` to avoid hostAlias |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.14.2](https://github.com/norwoodj/helm-docs/releases/v1.14.2)

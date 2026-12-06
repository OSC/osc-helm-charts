{{/*
Expand the name of the chart.
*/}}
{{- define "openchami.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "openchami.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "openchami.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "openchami.labels" -}}
helm.sh/chart: {{ include "openchami.chart" . }}
{{ include "openchami.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "openchami.selectorLabels" -}}
app.kubernetes.io/name: {{ include "openchami.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "openchami.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "openchami.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{- define "openchami.smd.url" -}}
{{ if .Values.mtls.enable }}https{{ else }}http{{ end }}://smd:{{ .Values.smd.service.port }}
{{- end }}

{{/*
Create image pull secrets list from component-specific or global values.
Usage: {{ include "openchami.imagePullSecrets" (dict "component" "smd" "Context" $) }}
Returns properly formatted imagePullSecrets array with "- name: <secret>" format.
Expects imagePullSecrets to be an array of strings (secret names).
*/}}
{{- define "openchami.imagePullSecrets" -}}
{{- $component := .component -}}
{{- $context := .Context -}}
{{- $localSecrets := (index $context.Values $component).imagePullSecrets -}}
{{- $globalSecrets := $context.Values.global.imagePullSecrets -}}
{{- $secrets := $localSecrets | default $globalSecrets -}}
{{- if $secrets -}}
{{- range $secrets -}}
{{- $secretName := tpl . $context -}}
- name: {{ $secretName | quote }}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Create the SMD image name
*/}}
{{- define "openchami.smd.image" -}}
{{- $registry := .Values.global.imageRegistry | default .Values.smd.image.registry -}}
{{- $image := .Values.smd.image.repository | default "openchami/smd" -}}
{{- $tag := .Values.smd.image.tag -}}
{{- printf "%s/%s:%s" $registry $image $tag -}}
{{- end -}}

{{/*
Create the tokensmith image name
*/}}
{{- define "openchami.tokensmith.image" -}}
{{- $registry := .Values.global.imageRegistry | default .Values.tokensmith.image.registry -}}
{{- $image := .Values.tokensmith.image.repository | default "openchami/tokensmith" -}}
{{- $tag := .Values.tokensmith.image.tag -}}
{{- printf "%s/%s:%s" $registry $image $tag -}}
{{- end -}}

{{/*
Create the boot-service image name
*/}}
{{- define "openchami.bootService.image" -}}
{{- $registry := .Values.global.imageRegistry | default .Values.bootService.image.registry -}}
{{- $image := .Values.bootService.image.repository | default "openchami/boot-service" -}}
{{- $tag := .Values.bootService.image.tag -}}
{{- printf "%s/%s:%s" $registry $image $tag -}}
{{- end -}}

{{/*
Create the metadata-service image name
*/}}
{{- define "openchami.metadataService.image" -}}
{{- $registry := .Values.global.imageRegistry | default .Values.metadataService.image.registry -}}
{{- $image := .Values.metadataService.image.repository | default "openchami/metadata-service" -}}
{{- $tag := .Values.metadataService.image.tag -}}
{{- printf "%s/%s:%s" $registry $image $tag -}}
{{- end -}}

{{/*
Create the coresmd-coredhcp image name
*/}}
{{- define "openchami.coredhcp.image" -}}
{{- $registry := .Values.global.imageRegistry | default .Values.coredhcp.image.registry -}}
{{- $image := .Values.coredhcp.image.repository | default "openchami/coresmd" -}}
{{- $tag := .Values.coredhcp.image.tag -}}
{{- printf "%s/%s:%s" $registry $image $tag -}}
{{- end -}}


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
Create the image name from image configuration.
Usage: {{ include "openchami.image" (dict "image" .Values.smd.image "context" $) }}
Expects: .image.registry, .image.repository, .image.tag
Uses context.Values.global.imageRegistry first, then falls back to image.registry.
*/}}
{{- define "openchami.image" -}}
{{- $image := .image -}}
{{- $context := .context -}}
{{- $registry := $context.Values.global.imageRegistry | default $image.registry -}}
{{- $repository := $image.repository -}}
{{- $tag := $image.tag -}}
{{- printf "%s/%s:%s" $registry $repository $tag -}}
{{- end -}}


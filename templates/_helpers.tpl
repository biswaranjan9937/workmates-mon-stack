{{/* vim: set filetype=mustache: */}}
{{/*
Expand the name of the chart.
*/}}
{{- define "loki-stack.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "loki-stack.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- printf "workmates-%s" .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else -}}
{{- $name := default .Chart.Name .Values.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- printf "workmates-%s" .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else -}}
{{- printf "workmates-%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "loki-stack.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Override the naming defined by the prometheus chart.
Added as a fix for https://github.com/grafana/loki/issues/1169
*/}}
{{- define "prometheus.fullname" -}}
{{- printf "workmates-%s-%s" .Release.Name "prometheus-server" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
The service name to connect to Loki. Defaults to the same logic as "loki.fullname"
*/}}
{{- define "loki.serviceName" -}}
{{- if .Values.loki.serviceName -}}
{{- printf "workmates-%s" .Values.loki.serviceName | trunc 63 | trimSuffix "-" }}
{{- else if .Values.loki.fullnameOverride -}}
{{- printf "workmates-%s" .Values.loki.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else -}}
{{- $name := default "loki" .Values.loki.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- printf "workmates-%s" .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else -}}
{{- printf "workmates-%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Create a default fully qualified storage class name of type EBS.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "ebs-sc.fullname" -}}
workmates-ebs-sc
{{- end }}

{{/*
Create a default fully qualified storage class name of type EFS.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "efs-sc.fullname" -}}
workmates-efs-sc
{{- end }}

{{/*
Create a default fully qualified grafana-smtp-secret name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "grafana-smtp-secret.fullname" -}}
{{- printf "workmates-%s-grafana-smtp" .Release.Name | trunc 63 | trimSuffix "-" }}
{{- end -}}

{{- define "workmates-mon-stack.smtpSecretName" -}}
{{- if .Values.grafana.smtp.existingSecret }}
{{- .Values.grafana.smtp.existingSecret }}
{{- else }}
{{ include "grafana-smtp-secret.fullname" . }}
{{- end }}
{{- end }}
{{- define "portfolio-api.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "portfolio-api.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "portfolio-api.name" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "portfolio-api.labels" -}}
app.kubernetes.io/name: {{ include "portfolio-api.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}


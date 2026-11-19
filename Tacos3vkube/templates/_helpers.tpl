{{/* Prefix for resource names: fullnameOverride, else the release name. */}}
{{- define "tacos.fullname" -}}
{{- default .Release.Name .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/* Labels shared by every resource. */}}
{{- define "tacos.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
app.kubernetes.io/part-of: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/* Selector labels for one component. Usage: include "tacos.selectorLabels" (list . "backend") */}}
{{- define "tacos.selectorLabels" -}}
{{- $root := index . 0 -}}
app.kubernetes.io/name: {{ index . 1 }}
app.kubernetes.io/instance: {{ $root.Release.Name }}
{{- end }}

{{/* Full image reference from an image block. */}}
{{- define "tacos.image" -}}
{{- printf "%s:%s" .repository (toString .tag) }}
{{- end }}

{{/* Names of the PostgreSQL subchart's service and secret, using the subchart's own naming logic. */}}
{{- define "tacos.postgres.fullname" -}}
{{- include "common.names.dependency.fullname" (dict "chartName" "postgresql" "chartValues" .Values.postgresql "context" .) }}
{{- end }}

{{- define "tacos.postgres.secretName" -}}
{{- default (include "tacos.postgres.fullname" .) .Values.postgresql.auth.existingSecret }}
{{- end }}

{{- define "tacos.frontend.fullname" -}}
{{- printf "%s-frontend" (include "tacos.fullname" .) }}
{{- end }}

{{- define "tacos.backend.fullname" -}}
{{- printf "%s-backend" (include "tacos.fullname" .) }}
{{- end }}

{{/*
Expand the name of the chart.
*/}}
{{- define "centcom.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "centcom.fullname" -}}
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
Name of the Secret the Deployment reads DATABASE_* env vars from. Defaults to
the Secret this chart's own database.yaml claim writes to
({{ centcom.fullname }}-postgres-connection) - but is overridable via
.Values.database.connectionSecretOverride, for a CNPG major-version-upgrade
cutover (see loafoe/crossplane-compositions' postgres-cnpg majorUpgrade
parameter): point this at a DIFFERENT Postgres claim's connection Secret
(e.g. a parallel claim's <other-claim-name>-postgres-connection) to cut the
app over to it without renaming/recreating this claim.
*/}}
{{- define "centcom.postgresConnectionSecretName" -}}
{{- .Values.database.connectionSecretOverride | default (printf "%s-postgres-connection" (include "centcom.fullname" .)) }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "centcom.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "centcom.labels" -}}
helm.sh/chart: {{ include "centcom.chart" . }}
{{ include "centcom.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ include "centcom.managedBy" . }}
{{- include "centcom.ownerLabels" . }}
{{- end }}

{{/*
Owner label rendered from environmentConfig.owner so workloads satisfy the
require-owner-label Kyverno policy. Omitted when unset.
*/}}
{{- define "centcom.ownerLabels" -}}
{{- if .Values.environmentConfig.owner }}
owner: {{ .Values.environmentConfig.owner | quote }}
{{- end }}
{{- end }}

{{/*
Value for the app.kubernetes.io/managed-by label, overridden by
environmentConfig.managedBy when set.
*/}}
{{- define "centcom.managedBy" -}}
{{- .Values.environmentConfig.managedBy | default .Release.Service -}}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "centcom.selectorLabels" -}}
app.kubernetes.io/name: {{ include "centcom.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "centcom.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "centcom.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

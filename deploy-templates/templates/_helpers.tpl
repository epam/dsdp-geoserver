{{- define "geoserver.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "geoserver.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "geoserver.labels" -}}
helm.sh/chart: {{ include "geoserver.chart" . }}
{{ include "geoserver.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "geoserver.selectorLabels" -}}
app.kubernetes.io/name: {{ include "geoserver.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "geoserver.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "geoserver.name" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{- define "geoserver.hostname" -}}
{{- printf "%s-%s.%s" .Release.Name .Release.Namespace .Values.dnsWildcard -}}
{{- end -}}

{{- define "geoserver.volumeName" -}}
{{- printf "%s-data" (include "geoserver.name" .) -}}
{{- end -}}

{{- define "geoserver.istioResources" -}}
{{- if .Values.istio.sidecar.resources.limits.cpu }}
sidecar.istio.io/proxyCPULimit: {{ .Values.istio.sidecar.resources.limits.cpu | quote }}
{{- end }}
{{- if .Values.istio.sidecar.resources.limits.memory }}
sidecar.istio.io/proxyMemoryLimit: {{ .Values.istio.sidecar.resources.limits.memory | quote }}
{{- end }}
{{- if .Values.istio.sidecar.resources.requests.cpu }}
sidecar.istio.io/proxyCPU: {{ .Values.istio.sidecar.resources.requests.cpu | quote }}
{{- end }}
{{- if .Values.istio.sidecar.resources.requests.memory }}
sidecar.istio.io/proxyMemory: {{ .Values.istio.sidecar.resources.requests.memory | quote }}
{{- end }}
{{- end -}}

{{- define "keycloak.urlPrefix" -}}
{{- printf "%s%s%s" .Values.keycloak.url "/realms/" .Release.Namespace -}}
{{- end -}}

{{- define "issuer.officer-portal" -}}
{{- printf "%s-%s" (include "keycloak.urlPrefix" .) .Values.keycloak.realms.officerPortal -}}
{{- end -}}

{{- define "jwksUri.officer-portal" -}}
{{- printf "%s-%s%s" (include "keycloak.urlPrefix" .) .Values.keycloak.realms.officerPortal .Values.keycloak.certificatesEndpoint -}}
{{- end -}}

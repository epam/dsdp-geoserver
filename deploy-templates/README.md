# geoserver

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 2.28.4](https://img.shields.io/badge/AppVersion-2.28.4-informational?style=flat-square)

A Helm chart for GeoServer

**Homepage:** <https://github.com/epam/dsdp-geoserver>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| DEV Team |  |  |

## Source Code

* <https://github.com/epam/dsdp-geoserver>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| clusterName | string | `""` |  |
| container.extraEnvVars | string | `""` |  |
| container.extraVolumeMounts | string | `""` |  |
| container.extraVolumes | string | `""` |  |
| container.httpHealthCheckPath | string | `"/geoserver/index.html"` |  |
| container.javaOpts | string | `""` | JVM and GeoServer startup options |
| container.livenessProbe | string | `"httpGet:\n  path: {{ .Values.container.httpHealthCheckPath }}\n  port: {{ .Values.container.port }}\nfailureThreshold: 10\ninitialDelaySeconds: 60\nperiodSeconds: 10\nsuccessThreshold: 1\ntimeoutSeconds: 5\n"` |  |
| container.port | int | `8080` |  |
| container.portName | string | `"http"` |  |
| container.readinessProbe | string | `"httpGet:\n  path: {{ .Values.container.httpHealthCheckPath }}\n  port: {{ .Values.container.port }}\nfailureThreshold: 30\ninitialDelaySeconds: 40\nperiodSeconds: 10\nsuccessThreshold: 1\ntimeoutSeconds: 1\n"` |  |
| container.resources.limits | object | `{}` |  |
| container.resources.requests | object | `{}` |  |
| container.securityContext | object | `{}` |  |
| dnsWildcard | string | `""` |  |
| eso.enabled | bool | `true` |  |
| eso.secretStore.kind | string | `"ClusterSecretStore"` |  |
| eso.secretStore.name | string | `"vault"` |  |
| fullnameOverride | string | `""` |  |
| global.deploymentMode | string | `nil` |  |
| global.deploymentStrategy | string | `"Recreate"` |  |
| global.imagePullSecrets | list | `[]` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.registry | string | `"docker.io"` |  |
| image.repo | string | `"kartoza/geoserver"` |  |
| image.version | string | `"2.28.4"` |  |
| imagePullSecrets | list | `[]` |  |
| ingress.enabled | bool | `true` |  |
| ingress.ingressClassName | string | `""` |  |
| istio.sidecar.enabled | bool | `true` |  |
| istio.sidecar.requestsLimitsEnabled | bool | `true` |  |
| istio.sidecar.resources.limits | object | `{}` |  |
| istio.sidecar.resources.requests | object | `{}` |  |
| keycloak.certificatesEndpoint | string | `"/protocol/openid-connect/certs"` |  |
| keycloak.realms.officerPortal | string | `"officer-portal"` |  |
| keycloak.url | string | `""` |  |
| nameOverride | string | `""` |  |
| officerPortal.hostname | string | `""` | Officer portal hostname used for GEOSERVER_CSRF_WHITELIST |
| podSecurityContext.runAsUser | int | `0` |  |
| secret.name | string | `"geo-server-admin-secret"` |  |
| secret.vaultPath | string | `"geoserver/credentials"` |  |
| service.port | int | `8080` |  |
| service.portName | string | `"http"` |  |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `"geoserver"` |  |
| volume.enabled | bool | `true` |  |
| volume.mountPath | string | `"/data"` |  |
| volume.readOnly | bool | `false` |  |
| volume.storageClass | string | `""` |  |
| volume.storageSize | string | `"8Gi"` |  |

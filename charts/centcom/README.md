# centcom

![Version: 0.109.0](https://img.shields.io/badge/Version-0.109.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: v0.433.0](https://img.shields.io/badge/AppVersion-v0.433.0-informational?style=flat-square)

MCP server for managing multiple centcom-satellite instances

**Homepage:** <https://github.com/loafoe/centcom>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| Andy Lo-A-Foe | <andy.lo-a-foe@philips.com> |  |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| agents[0].id | string | `"cluster-alpha"` |  |
| agents[0].jwt_audience | string | `"pico-agent-alpha"` |  |
| agents[0].url | string | `"http://pico-agent.alpha.svc.cluster.local:8080"` |  |
| agents[1].id | string | `"cluster-beta"` |  |
| agents[1].jwt_audience | string | `"pico-agent-beta"` |  |
| agents[1].url | string | `"http://pico-agent.beta.svc.cluster.local:8080"` |  |
| artifacts.userQuotaMB | int | `0` |  |
| channel.hermes.apiKeySecret.key | string | `"API_SERVER_KEY"` |  |
| channel.hermes.apiKeySecret.name | string | `""` |  |
| channel.hermes.url | string | `""` |  |
| channel.picoclaw.tokenSecret.key | string | `"token"` |  |
| channel.picoclaw.tokenSecret.name | string | `""` |  |
| channel.picoclaw.url | string | `""` |  |
| channel.type | string | `""` |  |
| cron.defaultChannel | string | `"cron:system"` |  |
| cron.enabled | bool | `false` |  |
| cron.groups | list | `[]` |  |
| cron.maxRunsPerWindow | int | `0` |  |
| database.allocatedStorage | string | `""` |  |
| database.barmanBackup.bucketName | string | `""` |  |
| database.barmanBackup.bucketPrefix | string | `""` |  |
| database.barmanBackup.compression | string | `"gzip"` |  |
| database.barmanBackup.credentialsSecretRef.accessKeyIdKey | string | `"ACCESS_KEY_ID"` |  |
| database.barmanBackup.credentialsSecretRef.name | string | `""` |  |
| database.barmanBackup.credentialsSecretRef.secretAccessKeyKey | string | `"ACCESS_SECRET_KEY"` |  |
| database.barmanBackup.enabled | bool | `false` |  |
| database.barmanBackup.endpointURL | string | `""` |  |
| database.barmanBackup.maxParallel | int | `0` |  |
| database.barmanBackup.retentionDays | int | `7` |  |
| database.barmanBackup.scheduleBaseBackup | string | `""` |  |
| database.cnpg | bool | `true` |  |
| database.connectionSecretOverride | string | `""` |  |
| database.databaseName | string | `"picomcp"` |  |
| database.enabled | bool | `false` |  |
| database.engineVersion | string | `""` |  |
| database.identifier | string | `""` |  |
| database.restoreFromBarman.enabled | bool | `false` |  |
| database.restoreFromBarman.targetTime | string | `""` |  |
| database.restoreFromSnapshot | bool | `false` |  |
| database.restoreFromVolumeSnapshot.enabled | bool | `false` |  |
| database.restoreFromVolumeSnapshot.sourceIdentifier | string | `""` |  |
| database.restoreFromVolumeSnapshot.storageClassName | string | `""` |  |
| database.size | string | `"small"` |  |
| database.snapshotId | string | `""` |  |
| database.snapshots.enabled | bool | `false` |  |
| database.snapshots.snapshotClassName | string | `""` |  |
| database.snapshots.storageClassName | string | `""` |  |
| database.storageClassName | string | `""` |  |
| database.username | string | `"picomcp"` |  |
| deploymentStrategy.maxSurge | string | `"25%"` |  |
| deploymentStrategy.maxUnavailable | string | `"25%"` |  |
| environmentConfig.managedBy | string | `""` |  |
| environmentConfig.owner | string | `""` |  |
| features.getResource | bool | `false` |  |
| features.mcpLegacyEnabled | bool | `false` |  |
| features.readOnly | bool | `false` |  |
| fullnameOverride | string | `""` |  |
| gracefulDrain.preStopSeconds | int | `8` |  |
| gracefulDrain.terminationGracePeriodSeconds | int | `40` |  |
| httpRoute.annotations | object | `{}` |  |
| httpRoute.enabled | bool | `false` |  |
| httpRoute.gatewayRef.name | string | `"platform"` |  |
| httpRoute.gatewayRef.namespace | string | `"kube-system"` |  |
| httpRoute.gatewayRef.sectionName | string | `"https"` |  |
| httpRoute.hostname | string | `""` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"ghcr.io/loafoe/centcom"` |  |
| image.tag | string | `""` |  |
| imagePullSecrets | list | `[]` |  |
| leaderElection.enabled | bool | `false` |  |
| livenessProbe | object | `{"failureThreshold":5,"timeoutSeconds":5}` | Liveness probe timing (SSE transport only — see server.transport). A failure here restarts the container, so this is deliberately more tolerant than a plain httpGet default (1s timeout, 3-strike threshold): on a shared, occasionally-noisy cluster (apiserver latency spikes, node/network jitter unrelated to this pod's own CPU/memory usage — see CLAUDE.md's aws-load-balancer-controller investigation for the same class of issue), a strict 1-second timeout can miss a request purely due to transient network delay even though the app itself is healthy and lightly loaded, causing an unnecessary, disruptive restart (kills in-flight chat/SSE streams and cron runs). |
| metrics | object | `{"port":9090}` | Metrics server configuration (separate port from main HTTP, not publicly exposed) |
| metrics.port | int | `9090` | Port for the internal metrics server (serves /metrics for Prometheus) |
| nameOverride | string | `""` |  |
| networkPolicy.enabled | bool | `false` |  |
| nodeSelector."kubernetes.io/os" | string | `"linux"` |  |
| otel.captureContent | bool | `false` |  |
| otel.enabled | bool | `false` |  |
| otel.endpoint | string | `""` |  |
| otel.protocol | string | `"grpc"` |  |
| picoclaw.enabled | bool | `false` |  |
| picoclaw.tokenSecret.key | string | `"token"` |  |
| picoclaw.tokenSecret.name | string | `""` |  |
| picoclaw.url | string | `""` |  |
| podAnnotations | object | `{}` |  |
| podDisruptionBudget.enabled | bool | `false` |  |
| podDisruptionBudget.minAvailable | int | `1` |  |
| podSecurityContext.fsGroup | int | `65532` |  |
| podSecurityContext.runAsGroup | int | `65532` |  |
| podSecurityContext.runAsNonRoot | bool | `true` |  |
| podSecurityContext.runAsUser | int | `65532` |  |
| podSecurityContext.seccompProfile.type | string | `"RuntimeDefault"` |  |
| readinessProbe | object | `{"timeoutSeconds":5}` | Readiness probe timing (SSE transport only). Failure here only pulls the pod out of Service endpoints temporarily (no restart), so it's lower stakes than livenessProbe above, but the same 1s-default timeout is still tight enough to flap under transient network jitter. |
| replicaCount | int | `1` |  |
| resources.limits.cpu | string | `"100m"` |  |
| resources.limits.memory | string | `"128Mi"` |  |
| resources.requests.cpu | string | `"10m"` |  |
| resources.requests.memory | string | `"32Mi"` |  |
| securityContext.allowPrivilegeEscalation | bool | `false` |  |
| securityContext.capabilities.drop[0] | string | `"ALL"` |  |
| securityContext.readOnlyRootFilesystem | bool | `true` |  |
| server.baseURL | string | `""` |  |
| server.mcpPort | int | `3000` |  |
| server.mcpPublic | bool | `false` |  |
| server.port | int | `8080` |  |
| server.transport | string | `"sse"` |  |
| service.port | int | `8080` |  |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| serviceIdentity.audience | string | `""` |  |
| serviceIdentity.clientCredentials | bool | `false` |  |
| serviceIdentity.credentialsSecret.name | string | `""` |  |
| serviceIdentity.credentialsSecret.oauth2SecretKey | string | `"oauth2-secret"` |  |
| serviceIdentity.credentialsSecret.passwordKey | string | `"password"` |  |
| serviceIdentity.credentialsSecret.usernameKey | string | `"username"` |  |
| serviceIdentity.enabled | bool | `false` |  |
| serviceIdentity.exchangeClientId | string | `""` |  |
| serviceIdentity.exchangeClientSecretRef.key | string | `"exchange-client-secret"` |  |
| serviceIdentity.exchangeClientSecretRef.name | string | `""` |  |
| serviceIdentity.iamURL | string | `""` |  |
| serviceIdentity.oidcIssuer | string | `""` |  |
| serviceIdentity.privateKeySecret.key | string | `"private-key"` |  |
| serviceIdentity.privateKeySecret.name | string | `""` |  |
| serviceIdentity.provider | string | `""` |  |
| serviceIdentity.serviceId | string | `""` |  |
| serviceIdentity.zitadelIssuer | string | `""` |  |
| serviceIdentity.zitadelKeySecretRef.key | string | `"key.json"` |  |
| serviceIdentity.zitadelKeySecretRef.name | string | `""` |  |
| serviceIdentity.zitadelProjectId | string | `""` |  |
| serviceMonitor | object | `{"enabled":false,"interval":"30s","labels":{},"metricRelabelings":[],"namespace":"","relabelings":[],"scrapeTimeout":"10s","targetLabels":[]}` | ServiceMonitor for Prometheus Operator scraping |
| serviceMonitor.enabled | bool | `false` | Enable ServiceMonitor creation |
| serviceMonitor.interval | string | `"30s"` | Scrape interval |
| serviceMonitor.labels | object | `{}` | Additional labels for ServiceMonitor discovery |
| serviceMonitor.metricRelabelings | list | `[]` | Metric relabeling rules |
| serviceMonitor.namespace | string | `""` | Namespace for the ServiceMonitor (defaults to release namespace) |
| serviceMonitor.relabelings | list | `[]` | Relabeling rules |
| serviceMonitor.scrapeTimeout | string | `"10s"` | Scrape timeout |
| serviceMonitor.targetLabels | list | `[]` | Target labels to transfer from the Service to scraped metrics |
| spire.agentSocket | string | `"unix:///spiffe-workload-api/spire-agent.sock"` |  |
| spire.csi.enabled | bool | `true` |  |
| spire.enabled | bool | `true` |  |
| spire.hostSocketPath | string | `"/run/spire/agent-sockets"` |  |
| spire.socketMountPath | string | `"/spiffe-workload-api"` |  |
| tolerations | list | `[]` |  |
| topologySpreadConstraints | list | `[]` |  |
| ui.logo.enabled | bool | `false` |  |
| viewCache.pollIntervalSeconds | int | `0` |  |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.14.2](https://github.com/norwoodj/helm-docs/releases/v1.14.2)

{
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  diagnosticMode: {
    // Transforms each element using the function f.
    mapArgs(f): { diagnosticMode+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { diagnosticMode+: { command: std.map(f, super.command) } },
    // Args to override all containers in the deployment
    withArgs(args): { diagnosticMode+: { args: if std.isArray(v=args) then args else [args] } },
    // Args to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { diagnosticMode+: { args+: if std.isArray(v=args) then args else [args] } },
    // Command to override all containers in the deployment
    withCommand(command): { diagnosticMode+: { command: if std.isArray(v=command) then command else [command] } },
    // Command to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { diagnosticMode+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable diagnostic mode (all probes will be disabled and the command will be overridden)
    //
    // Default: `false`
    withEnabled(enabled): { diagnosticMode+: { enabled: enabled } },
  },
  global: {
    compatibility: {
      openshift: {
        // Adapt the securityContext sections of the deployment to make them compatible with Openshift restricted-v2 SCC: remove runAsUser, runAsGroup and fsGroup and let the platform use their allowed default IDs. Possible values: auto (apply if the detected running cluster is Openshift), force (perform the adaptation always), disabled (do not perform adaptation)
        //
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    security: {
      // Allows skipping image verification
      //
      // Default: `false`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Global default StorageClass for Persistent Volume(s)
    //
    // Default: `""`
    withDefaultStorageClass(defaultStorageClass): { global+: { defaultStorageClass: defaultStorageClass } },
    // Global Docker registry secret names as an array
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
    // DEPRECATED: use global.defaultStorageClass instead
    //
    // Default: `""`
    withStorageClass(storageClass): { global+: { storageClass: storageClass } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Enable image debug mode
    //
    // Default: `false`
    withDebug(debug): { image+: { debug: debug } },
    // Spark image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // Spark image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Specify docker-registry secret names as an array
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Specify docker-registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] Spark image registry
    //
    // Default: `"docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [default: REPOSITORY_NAME/spark] Spark image repository
    //
    // Default: `"bitnami/spark"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"4.0.0-debian-12-r20"`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Transforms each element using the function f.
    mapExtraHosts(f): { ingress+: { extraHosts: std.map(f, super.extraHosts) } },
    // Transforms each element using the function f.
    mapExtraPaths(f): { ingress+: { extraPaths: std.map(f, super.extraPaths) } },
    // Transforms each element using the function f.
    mapExtraRules(f): { ingress+: { extraRules: std.map(f, super.extraRules) } },
    // Transforms each element using the function f.
    mapExtraTls(f): { ingress+: { extraTls: std.map(f, super.extraTls) } },
    // Transforms each element using the function f.
    mapSecrets(f): { ingress+: { secrets: std.map(f, super.secrets) } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Force Ingress API version (automatically detected if not set)
    //
    // Default: `""`
    withApiVersion(apiVersion): { ingress+: { apiVersion: apiVersion } },
    // Enable ingress controller resource
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    // The list of additional hostnames to be covered with this ingress record.
    withExtraHosts(extraHosts): { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // The list of additional hostnames to be covered with this ingress record.
    //
    // **Note:** This function appends passed data to existing values
    withExtraHostsMixin(extraHosts): { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // Any additional arbitrary paths that may need to be added to the ingress under the main host.
    withExtraPaths(extraPaths): { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // Any additional arbitrary paths that may need to be added to the ingress under the main host.
    //
    // **Note:** This function appends passed data to existing values
    withExtraPathsMixin(extraPaths): { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // Additional rules to be covered with this ingress record
    withExtraRules(extraRules): { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // Additional rules to be covered with this ingress record
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // The tls configuration for additional hostnames to be covered with this ingress record.
    withExtraTls(extraTls): { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // The tls configuration for additional hostnames to be covered with this ingress record.
    //
    // **Note:** This function appends passed data to existing values
    withExtraTlsMixin(extraTls): { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // Default host for the ingress resource
    //
    // Default: `"spark.local"`
    withHostname(hostname): { ingress+: { hostname: hostname } },
    // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
    //
    // Default: `""`
    withIngressClassName(ingressClassName): { ingress+: { ingressClassName: ingressClassName } },
    // The Path to Spark. You may need to set this to '/*' in order to use this with ALB ingress controllers.
    //
    // Default: `"/"`
    withPath(path): { ingress+: { path: path } },
    // Ingress path type
    //
    // Default: `"ImplementationSpecific"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
    // If you're providing your own certificates, please use this to add the certificates as secrets
    withSecrets(secrets): { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } },
    // If you're providing your own certificates, please use this to add the certificates as secrets
    //
    // **Note:** This function appends passed data to existing values
    withSecretsMixin(secrets): { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } },
    // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
    //
    // Default: `false`
    withSelfSigned(selfSigned): { ingress+: { selfSigned: selfSigned } },
    // Enable TLS configuration for the hostname defined at ingress.hostname parameter
    //
    // Default: `false`
    withTls(tls): { ingress+: { tls: tls } },
  },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  master: {
    containerPorts: {
      // Specify the port where the master listens to communicate with workers
      //
      // Default: `7077`
      withCluster(cluster): { master+: { containerPorts+: { cluster: cluster } } },
      // Specify the port where the web interface will listen on the master over HTTP
      //
      // Default: `8080`
      withHttp(http): { master+: { containerPorts+: { http: http } } },
      // Specify the port where the web interface will listen on the master over HTTPS
      //
      // Default: `8480`
      withHttps(https): { master+: { containerPorts+: { https: https } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { master+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { master+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { master+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { master+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { master+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { master+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { master+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { master+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { master+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { master+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { master+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { master+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { master+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { master+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { master+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { master+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { master+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    livenessProbe: {
      // Enable livenessProbe
      //
      // Default: `true`
      withEnabled(enabled): { master+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { master+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `180`
      withInitialDelaySeconds(initialDelaySeconds): { master+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `20`
      withPeriodSeconds(periodSeconds): { master+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { master+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { master+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { master+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { master+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraContainerPorts(f): { master+: { extraContainerPorts: std.map(f, super.extraContainerPorts) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { master+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeClaimTemplates(f): { master+: { extraVolumeClaimTemplates: std.map(f, super.extraVolumeClaimTemplates) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { master+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { master+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { master+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { master+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { master+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { master+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { master+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { master+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { master+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Don't require client label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { master+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { master+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Specifies whether a NetworkPolicy should be created
      //
      // Default: `true`
      withEnabled(enabled): { master+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { master+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { master+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { master+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { master+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces
      withIngressNSMatchLabels(ingressNSMatchLabels): { master+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { master+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { master+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { master+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { master+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Spark master node label key to match Ignored if `master.affinity` is set.
      //
      // Default: `""`
      withKey(key): { master+: { nodeAffinityPreset+: { key: key } } },
      // Spark master node affinity preset type. Ignored if `master.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { master+: { nodeAffinityPreset+: { type: type } } },
      // Spark master node label values to match. Ignored if `master.affinity` is set.
      withValues(values): { master+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Spark master node label values to match. Ignored if `master.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { master+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation
      //
      // Default: `true`
      withCreate(create): { master+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable. Defaults to `1` if both `master.pdb.minAvailable` and `master.pdb.maxUnavailable` are empty.
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { master+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { master+: { pdb+: { minAvailable: minAvailable } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { master+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { master+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context
      //
      // Default: `true`
      withEnabled(enabled): { master+: { podSecurityContext+: { enabled: enabled } } },
      // Set master pod's Security Context Group ID
      //
      // Default: `1001`
      withFsGroup(fsGroup): { master+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { master+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { master+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { master+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { master+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { master+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe
      //
      // Default: `true`
      withEnabled(enabled): { master+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { master+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { master+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { master+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { master+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { master+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    startupProbe: {
      // Enable startupProbe
      //
      // Default: `false`
      withEnabled(enabled): { master+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { master+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { master+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { master+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { master+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { master+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Master statefulset strategy type.
      //
      // Default: `"RollingUpdate"`
      withType(type): { master+: { updateStrategy+: { type: type } } },
    },
    // Spark master affinity for pod assignment
    withAffinity(affinity): { master+: { affinity: affinity } },
    // Spark master affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { master+: { affinity+: affinity } },
    // Override default container args (useful when using custom images)
    withArgs(args): { master+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { master+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { master+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Override default container command (useful when using custom images)
    withCommand(command): { master+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { master+: { command+: if std.isArray(v=command) then command else [command] } },
    // Use a string to set the config options for in the form "-Dx=y"
    //
    // Default: `""`
    withConfigOptions(configOptions): { master+: { configOptions: configOptions } },
    withContainerPorts(containerPorts): { master+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { master+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { master+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { master+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { master+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { master+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { master+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { master+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { master+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { master+: { customStartupProbe+: customStartupProbe } },
    // Set the memory limit for the master daemon
    //
    // Default: `""`
    withDaemonMemoryLimit(daemonMemoryLimit): { master+: { daemonMemoryLimit: daemonMemoryLimit } },
    // Deploy master statefulset
    //
    // Default: `true`
    withEnabled(enabled): { master+: { enabled: enabled } },
    // The name of an existing ConfigMap with your custom configuration for master
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { master+: { existingConfigmap: existingConfigmap } },
    // Specify the port where the running jobs inside the masters listens
    withExtraContainerPorts(extraContainerPorts): { master+: { extraContainerPorts: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] } },
    // Specify the port where the running jobs inside the masters listens
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainerPortsMixin(extraContainerPorts): { master+: { extraContainerPorts+: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] } },
    // Extra environment variables to pass to the master container
    withExtraEnvVars(extraEnvVars): { master+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for master nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { master+: { extraEnvVarsCM: extraEnvVarsCM } },
    // Extra environment variables to pass to the master container
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { master+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for master nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { master+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Optionally specify extra list of volumesClaimTemplates for the master statefulset
    withExtraVolumeClaimTemplates(extraVolumeClaimTemplates): { master+: { extraVolumeClaimTemplates: if std.isArray(v=extraVolumeClaimTemplates) then extraVolumeClaimTemplates else [extraVolumeClaimTemplates] } },
    // Optionally specify extra list of volumesClaimTemplates for the master statefulset
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeClaimTemplatesMixin(extraVolumeClaimTemplates): { master+: { extraVolumeClaimTemplates+: if std.isArray(v=extraVolumeClaimTemplates) then extraVolumeClaimTemplates else [extraVolumeClaimTemplates] } },
    // Optionally specify extra list of additional volumeMounts for the master container(s)
    withExtraVolumeMounts(extraVolumeMounts): { master+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for the master container(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { master+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes for the master pod(s)
    withExtraVolumes(extraVolumes): { master+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes for the master pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { master+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { master+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { master+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add initContainers to the master pods.
    withInitContainers(initContainers): { master+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add initContainers to the master pods.
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { master+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // for the master container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { master+: { lifecycleHooks: lifecycleHooks } },
    // for the master container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { master+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { master+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { master+: { livenessProbe+: livenessProbe } },
    withNetworkPolicy(networkPolicy): { master+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { master+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { master+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { master+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Spark master node labels for pod assignment
    withNodeSelector(nodeSelector): { master+: { nodeSelector: nodeSelector } },
    // Spark master node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { master+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { master+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { master+: { pdb+: pdb } },
    // Spark master pod affinity preset. Ignored if `master.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { master+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for pods in StatefulSet
    withPodAnnotations(podAnnotations): { master+: { podAnnotations: podAnnotations } },
    // Annotations for pods in StatefulSet
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { master+: { podAnnotations+: podAnnotations } },
    // Spark master pod anti-affinity preset. Ignored if `master.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { master+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Extra labels for pods in StatefulSet
    withPodLabels(podLabels): { master+: { podLabels: podLabels } },
    // Extra labels for pods in StatefulSet
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { master+: { podLabels+: podLabels } },
    withPodSecurityContext(podSecurityContext): { master+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { master+: { podSecurityContext+: podSecurityContext } },
    // master pods' priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { master+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { master+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { master+: { readinessProbe+: readinessProbe } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { master+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { master+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if master.resources is set (master.resources is recommended for production).
    //
    // Default: `"small"`
    withResourcesPreset(resourcesPreset): { master+: { resourcesPreset: resourcesPreset } },
    // Name of the k8s scheduler (other than default) for master pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { master+: { schedulerName: schedulerName } },
    // Add additional sidecar containers to the master pod(s)
    withSidecars(sidecars): { master+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Add additional sidecar containers to the master pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { master+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { master+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { master+: { startupProbe+: startupProbe } },
    // Seconds Redmine pod needs to terminate gracefully
    //
    // Default: `""`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { master+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Spark master tolerations for pod assignment
    withTolerations(tolerations): { master+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Spark master tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { master+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for pod assignment spread across your cluster among failure-domains. Evaluated as a template
    withTopologySpreadConstraints(topologySpreadConstraints): { master+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for pod assignment spread across your cluster among failure-domains. Evaluated as a template
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { master+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { master+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { master+: { updateStrategy+: updateStrategy } },
  },
  metrics: {
    // [object] Annotations for the Prometheus metrics on master nodes
    masterAnnotations: {
      // Default: `"/metrics/"`
      withPrometheusIoPath(prometheusIoPath): { metrics+: { masterAnnotations+: { 'prometheus.io/path': prometheusIoPath } } },
      // Default: `"{{ .Values.master.containerPorts.http }}"`
      withPrometheusIoPort(prometheusIoPort): { metrics+: { masterAnnotations+: { 'prometheus.io/port': prometheusIoPort } } },
      // Default: `"true"`
      withPrometheusIoScrape(prometheusIoScrape): { metrics+: { masterAnnotations+: { 'prometheus.io/scrape': prometheusIoScrape } } },
    },
    podMonitor: {
      // Transforms each element using the function f.
      mapExtraMetricsEndpoints(f): { metrics+: { podMonitor+: { extraMetricsEndpoints: std.map(f, super.extraMetricsEndpoints) } } },
      // Additional labels that can be used so PodMonitors will be discovered by Prometheus
      withAdditionalLabels(additionalLabels): { metrics+: { podMonitor+: { additionalLabels: additionalLabels } } },
      // Additional labels that can be used so PodMonitors will be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { podMonitor+: { additionalLabels+: additionalLabels } } },
      // If the operator is installed in your cluster, set to true to create a PodMonitor Resource for scraping metrics using PrometheusOperator
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { podMonitor+: { enabled: enabled } } },
      // Add metrics endpoints for monitoring the jobs running in the worker nodes
      withExtraMetricsEndpoints(extraMetricsEndpoints): { metrics+: { podMonitor+: { extraMetricsEndpoints: if std.isArray(v=extraMetricsEndpoints) then extraMetricsEndpoints else [extraMetricsEndpoints] } } },
      // Add metrics endpoints for monitoring the jobs running in the worker nodes
      //
      // **Note:** This function appends passed data to existing values
      withExtraMetricsEndpointsMixin(extraMetricsEndpoints): { metrics+: { podMonitor+: { extraMetricsEndpoints+: if std.isArray(v=extraMetricsEndpoints) then extraMetricsEndpoints else [extraMetricsEndpoints] } } },
      // Specify the interval at which metrics should be scraped
      //
      // Default: `"30s"`
      withInterval(interval): { metrics+: { podMonitor+: { interval: interval } } },
      // Specify the namespace in which the podMonitor resource will be created
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { podMonitor+: { namespace: namespace } } },
      // Specify the timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { podMonitor+: { scrapeTimeout: scrapeTimeout } } },
    },
    prometheusRule: {
      // Transforms each element using the function f.
      mapRules(f): { metrics+: { prometheusRule+: { rules: std.map(f, super.rules) } } },
      // Additional labels that can be used so prometheusRules will be discovered by Prometheus
      withAdditionalLabels(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels: additionalLabels } } },
      // Additional labels that can be used so prometheusRules will be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels+: additionalLabels } } },
      // Set this to true to create prometheusRules for Prometheus
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { prometheusRule+: { enabled: enabled } } },
      // Namespace where the prometheusRules resource should be created
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { prometheusRule+: { namespace: namespace } } },
      // Custom Prometheus [rules](https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/)
      withRules(rules): { metrics+: { prometheusRule+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Custom Prometheus [rules](https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/)
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { metrics+: { prometheusRule+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    // Start a side-car prometheus exporter
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    // [object] Annotations for the Prometheus metrics on master nodes
    withMasterAnnotations(masterAnnotations): { metrics+: { masterAnnotations: masterAnnotations } },
    // [object] Annotations for the Prometheus metrics on master nodes
    //
    // **Note:** This function merges passed data with existing values
    withMasterAnnotationsMixin(masterAnnotations): { metrics+: { masterAnnotations+: masterAnnotations } },
    withPodMonitor(podMonitor): { metrics+: { podMonitor: podMonitor } },
    // **Note:** This function merges passed data with existing values
    withPodMonitorMixin(podMonitor): { metrics+: { podMonitor+: podMonitor } },
    withPrometheusRule(prometheusRule): { metrics+: { prometheusRule: prometheusRule } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { metrics+: { prometheusRule+: prometheusRule } },
    // [object] Annotations for the Prometheus metrics on worker nodes
    withWorkerAnnotations(workerAnnotations): { metrics+: { workerAnnotations: workerAnnotations } },
    // [object] Annotations for the Prometheus metrics on worker nodes
    //
    // **Note:** This function merges passed data with existing values
    withWorkerAnnotationsMixin(workerAnnotations): { metrics+: { workerAnnotations+: workerAnnotations } },
    // [object] Annotations for the Prometheus metrics on worker nodes
    workerAnnotations: {
      // Default: `"/metrics/"`
      withPrometheusIoPath(prometheusIoPath): { metrics+: { workerAnnotations+: { 'prometheus.io/path': prometheusIoPath } } },
      // Default: `"{{ .Values.worker.containerPorts.http }}"`
      withPrometheusIoPort(prometheusIoPort): { metrics+: { workerAnnotations+: { 'prometheus.io/port': prometheusIoPort } } },
      // Default: `"true"`
      withPrometheusIoScrape(prometheusIoScrape): { metrics+: { workerAnnotations+: { 'prometheus.io/scrape': prometheusIoScrape } } },
    },
  },
  security: {
    rpc: {
      // Enable the RPC authentication
      //
      // Default: `false`
      withAuthenticationEnabled(authenticationEnabled): { security+: { rpc+: { authenticationEnabled: authenticationEnabled } } },
      // Enable the encryption for RPC
      //
      // Default: `false`
      withEncryptionEnabled(encryptionEnabled): { security+: { rpc+: { encryptionEnabled: encryptionEnabled } } },
    },
    ssl: {
      // Create self-signed TLS certificates. Currently only supports PEM certificates
      //
      // Default: `false`
      withAutoGenerated(autoGenerated): { security+: { ssl+: { autoGenerated: autoGenerated } } },
      // Enable the SSL configuration
      //
      // Default: `false`
      withEnabled(enabled): { security+: { ssl+: { enabled: enabled } } },
      // Name of the existing secret containing the TLS certificates
      //
      // Default: `""`
      withExistingSecret(existingSecret): { security+: { ssl+: { existingSecret: existingSecret } } },
      // Set the password of the JKS Keystore
      //
      // Default: `""`
      withKeystorePassword(keystorePassword): { security+: { ssl+: { keystorePassword: keystorePassword } } },
      // Enable the client authentication
      //
      // Default: `false`
      withNeedClientAuth(needClientAuth): { security+: { ssl+: { needClientAuth: needClientAuth } } },
      // Set the SSL protocol
      //
      // Default: `"TLSv1.2"`
      withProtocol(protocol): { security+: { ssl+: { protocol: protocol } } },
      // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
      withResources(resources): { security+: { ssl+: { resources: resources } } },
      // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { security+: { ssl+: { resources+: resources } } },
      // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if security.ssl.resources is set (security.ssl.resources is recommended for production).
      //
      // Default: `"small"`
      withResourcesPreset(resourcesPreset): { security+: { ssl+: { resourcesPreset: resourcesPreset } } },
      // Truststore password.
      //
      // Default: `""`
      withTruststorePassword(truststorePassword): { security+: { ssl+: { truststorePassword: truststorePassword } } },
    },
    // Name of the secret that contains the certificates.
    //
    // Default: `""`
    withCertificatesSecretName(certificatesSecretName): { security+: { certificatesSecretName: certificatesSecretName } },
    // Name of the secret that contains all the passwords
    //
    // Default: `""`
    withPasswordsSecretName(passwordsSecretName): { security+: { passwordsSecretName: passwordsSecretName } },
    withRpc(rpc): { security+: { rpc: rpc } },
    // **Note:** This function merges passed data with existing values
    withRpcMixin(rpc): { security+: { rpc+: rpc } },
    withSsl(ssl): { security+: { ssl: ssl } },
    // **Note:** This function merges passed data with existing values
    withSslMixin(ssl): { security+: { ssl+: ssl } },
    // Enables local storage encryption
    //
    // Default: `false`
    withStorageEncryptionEnabled(storageEncryptionEnabled): { security+: { storageEncryptionEnabled: storageEncryptionEnabled } },
  },
  service: {
    headless: {
      // Annotations for the headless service.
      withAnnotations(annotations): { service+: { headless+: { annotations: annotations } } },
      // Annotations for the headless service.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { service+: { headless+: { annotations+: annotations } } },
    },
    // Transforms each element using the function f.
    mapExtraPorts(f): { service+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    nodePorts: {
      // Kubernetes cluster node port
      //
      // Default: `""`
      withCluster(cluster): { service+: { nodePorts+: { cluster: cluster } } },
      // Kubernetes web node port for HTTP
      //
      // Default: `""`
      withHttp(http): { service+: { nodePorts+: { http: http } } },
      // Kubernetes web node port for HTTPS
      //
      // Default: `""`
      withHttps(https): { service+: { nodePorts+: { https: https } } },
    },
    ports: {
      // Spark cluster port
      //
      // Default: `7077`
      withCluster(cluster): { service+: { ports+: { cluster: cluster } } },
      // Spark client port for HTTP
      //
      // Default: `80`
      withHttp(http): { service+: { ports+: { http: http } } },
      // Spark client port for HTTPS
      //
      // Default: `443`
      withHttps(https): { service+: { ports+: { https: https } } },
    },
    // Additional custom annotations for Spark service
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Additional custom annotations for Spark service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Spark service Cluster IP
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // Spark service external traffic policy
    //
    // Default: `"Cluster"`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Extra ports to expose in Spark service (normally used with the `sidecars` value)
    withExtraPorts(extraPorts): { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Extra ports to expose in Spark service (normally used with the `sidecars` value)
    //
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    withHeadless(headless): { service+: { headless: headless } },
    // **Note:** This function merges passed data with existing values
    withHeadlessMixin(headless): { service+: { headless+: headless } },
    // Load balancer IP if spark service type is `LoadBalancer`
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Spark service Load Balancer sources
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Spark service Load Balancer sources
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withNodePorts(nodePorts): { service+: { nodePorts: nodePorts } },
    // **Note:** This function merges passed data with existing values
    withNodePortsMixin(nodePorts): { service+: { nodePorts+: nodePorts } },
    withPorts(ports): { service+: { ports: ports } },
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { service+: { ports+: ports } },
    // Control where client requests go, to the same pod or round-robin
    //
    // Default: `"None"`
    withSessionAffinity(sessionAffinity): { service+: { sessionAffinity: sessionAffinity } },
    // Additional settings for the sessionAffinity
    withSessionAffinityConfig(sessionAffinityConfig): { service+: { sessionAffinityConfig: sessionAffinityConfig } },
    // Additional settings for the sessionAffinity
    //
    // **Note:** This function merges passed data with existing values
    withSessionAffinityConfigMixin(sessionAffinityConfig): { service+: { sessionAffinityConfig+: sessionAffinityConfig } },
    // Kubernetes Service type
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Annotations for Spark Service Account
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations for Spark Service Account
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Automount API credentials for a service account.
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Enable the creation of a ServiceAccount for Spark pods
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the ServiceAccount to use.
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  // Kubernetes cluster domain name
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Annotations to add to all deployed objects
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Annotations to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Labels to add to all deployed objects
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  withDiagnosticMode(diagnosticMode): { diagnosticMode: diagnosticMode },
  // **Note:** This function merges passed data with existing values
  withDiagnosticModeMixin(diagnosticMode): { diagnosticMode+: diagnosticMode },
  // Array of extra objects to deploy with the release
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // String to fully override common.names.fullname template
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Enable HOST Network
  //
  // Default: `false`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Dictionary of init scripts. Evaluated as a template.
  withInitScripts(initScripts): { initScripts: initScripts },
  // ConfigMap with the init scripts. Evaluated as a template.
  //
  // Default: `""`
  withInitScriptsCM(initScriptsCM): { initScriptsCM: initScriptsCM },
  // Dictionary of init scripts. Evaluated as a template.
  //
  // **Note:** This function merges passed data with existing values
  withInitScriptsMixin(initScripts): { initScripts+: initScripts },
  // Secret containing `/docker-entrypoint-initdb.d` scripts to be executed at initialization time that contain sensitive data. Evaluated as a template.
  //
  // Default: `""`
  withInitScriptsSecret(initScriptsSecret): { initScriptsSecret: initScriptsSecret },
  // Force target Kubernetes version (using Helm capabilities if not set)
  //
  // Default: `""`
  withKubeVersion(kubeVersion): { kubeVersion: kubeVersion },
  withMaster(master): { master: master },
  // **Note:** This function merges passed data with existing values
  withMasterMixin(master): { master+: master },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // String to partially override common.names.fullname template (will maintain the release name)
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // String to fully override common.names.namespace
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withSecurity(security): { security: security },
  // **Note:** This function merges passed data with existing values
  withSecurityMixin(security): { security+: security },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withWorker(worker): { worker: worker },
  // **Note:** This function merges passed data with existing values
  withWorkerMixin(worker): { worker+: worker },
  worker: {
    autoscaling: {
      // Enable replica autoscaling depending on CPU
      //
      // Default: `false`
      withEnabled(enabled): { worker+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of worker replicas
      //
      // Default: `5`
      withMaxReplicas(maxReplicas): { worker+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Minimum number of worker replicas
      //
      // Default: `""`
      withMinReplicas(minReplicas): { worker+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage
      //
      // Default: `50`
      withTargetCPU(targetCPU): { worker+: { autoscaling+: { targetCPU: targetCPU } } },
      // Target Memory utilization percentage
      //
      // Default: `""`
      withTargetMemory(targetMemory): { worker+: { autoscaling+: { targetMemory: targetMemory } } },
    },
    containerPorts: {
      // Specify the port where the worker listens to communicate with workers
      //
      // Default: `""`
      withCluster(cluster): { worker+: { containerPorts+: { cluster: cluster } } },
      // Specify the port where the web interface will listen on the worker over HTTP
      //
      // Default: `8080`
      withHttp(http): { worker+: { containerPorts+: { http: http } } },
      // Specify the port where the web interface will listen on the worker over HTTPS
      //
      // Default: `8480`
      withHttps(https): { worker+: { containerPorts+: { https: https } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { worker+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { worker+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { worker+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { worker+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { worker+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { worker+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { worker+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { worker+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { worker+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { worker+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { worker+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { worker+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { worker+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { worker+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { worker+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { worker+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { worker+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    livenessProbe: {
      // Enable livenessProbe
      //
      // Default: `true`
      withEnabled(enabled): { worker+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { worker+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `180`
      withInitialDelaySeconds(initialDelaySeconds): { worker+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `20`
      withPeriodSeconds(periodSeconds): { worker+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { worker+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { worker+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { worker+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { worker+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraContainerPorts(f): { worker+: { extraContainerPorts: std.map(f, super.extraContainerPorts) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { worker+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeClaimTemplates(f): { worker+: { extraVolumeClaimTemplates: std.map(f, super.extraVolumeClaimTemplates) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { worker+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { worker+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { worker+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { worker+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { worker+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { worker+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { worker+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapExtraEgress(f): { worker+: { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } } },
      // Transforms each element using the function f.
      mapExtraIngress(f): { worker+: { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } } },
      // Don't require client label for connections
      //
      // Default: `true`
      withAllowExternal(allowExternal): { worker+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Allow the pod to access any range of port and all destinations.
      //
      // Default: `true`
      withAllowExternalEgress(allowExternalEgress): { worker+: { networkPolicy+: { allowExternalEgress: allowExternalEgress } } },
      // Specifies whether a NetworkPolicy should be created
      //
      // Default: `true`
      withEnabled(enabled): { worker+: { networkPolicy+: { enabled: enabled } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraEgress(extraEgress): { worker+: { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraEgressMixin(extraEgress): { worker+: { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      withExtraIngress(extraIngress): { worker+: { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [array] Add extra ingress rules to the NetworkPolicy
      //
      // **Note:** This function appends passed data to existing values
      withExtraIngressMixin(extraIngress): { worker+: { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } } },
      // [object] Labels to match to allow traffic from other namespaces
      withIngressNSMatchLabels(ingressNSMatchLabels): { worker+: { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } } },
      // [object] Labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { worker+: { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { worker+: { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } } },
      // [object] Pod labels to match to allow traffic from other namespaces
      //
      // **Note:** This function merges passed data with existing values
      withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { worker+: { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } } },
    },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { worker+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Spark worker node label key to match Ignored if `worker.affinity` is set.
      //
      // Default: `""`
      withKey(key): { worker+: { nodeAffinityPreset+: { key: key } } },
      // Spark worker node affinity preset type. Ignored if `worker.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { worker+: { nodeAffinityPreset+: { type: type } } },
      // Spark worker node label values to match. Ignored if `worker.affinity` is set.
      withValues(values): { worker+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Spark worker node label values to match. Ignored if `worker.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { worker+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    pdb: {
      // Enable/disable a Pod Disruption Budget creation
      //
      // Default: `true`
      withCreate(create): { worker+: { pdb+: { create: create } } },
      // Maximum number/percentage of pods that may be made unavailable. Defaults to `1` if both `worker.pdb.minAvailable` and `worker.pdb.maxUnavailable` are empty.
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { worker+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Minimum number/percentage of pods that should remain scheduled
      //
      // Default: `""`
      withMinAvailable(minAvailable): { worker+: { pdb+: { minAvailable: minAvailable } } },
    },
    podSecurityContext: {
      // Transforms each element using the function f.
      mapSupplementalGroups(f): { worker+: { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } } },
      // Transforms each element using the function f.
      mapSysctls(f): { worker+: { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } } },
      // Enable security context
      //
      // Default: `true`
      withEnabled(enabled): { worker+: { podSecurityContext+: { enabled: enabled } } },
      // Group ID for the container
      //
      // Default: `1001`
      withFsGroup(fsGroup): { worker+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Set filesystem group change policy
      //
      // Default: `"Always"`
      withFsGroupChangePolicy(fsGroupChangePolicy): { worker+: { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } } },
      // [object,nullable] SELinux options for the container
      withSeLinuxOptions(seLinuxOptions): { worker+: { podSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] SELinux options for the container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { worker+: { podSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      // Set filesystem extra groups
      withSupplementalGroups(supplementalGroups): { worker+: { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set filesystem extra groups
      //
      // **Note:** This function appends passed data to existing values
      withSupplementalGroupsMixin(supplementalGroups): { worker+: { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } } },
      // Set kernel settings using the sysctl interface
      withSysctls(sysctls): { worker+: { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
      // Set kernel settings using the sysctl interface
      //
      // **Note:** This function appends passed data to existing values
      withSysctlsMixin(sysctls): { worker+: { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } } },
    },
    readinessProbe: {
      // Enable readinessProbe
      //
      // Default: `true`
      withEnabled(enabled): { worker+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { worker+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { worker+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { worker+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { worker+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { worker+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    startupProbe: {
      // Enable startupProbe
      //
      // Default: `true`
      withEnabled(enabled): { worker+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { worker+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { worker+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { worker+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { worker+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { worker+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      // Worker statefulset strategy type.
      //
      // Default: `"RollingUpdate"`
      withType(type): { worker+: { updateStrategy+: { type: type } } },
    },
    // Spark worker affinity for pod assignment
    withAffinity(affinity): { worker+: { affinity: affinity } },
    // Spark worker affinity for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { worker+: { affinity+: affinity } },
    // Override default container args (useful when using custom images)
    withArgs(args): { worker+: { args: if std.isArray(v=args) then args else [args] } },
    // Override default container args (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { worker+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { worker+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { worker+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { worker+: { autoscaling+: autoscaling } },
    // Override default container command (useful when using custom images)
    withCommand(command): { worker+: { command: if std.isArray(v=command) then command else [command] } },
    // Override default container command (useful when using custom images)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { worker+: { command+: if std.isArray(v=command) then command else [command] } },
    // Set extra options to configure the worker in the form `-Dx=y`
    //
    // Default: `""`
    withConfigOptions(configOptions): { worker+: { configOptions: configOptions } },
    withContainerPorts(containerPorts): { worker+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { worker+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { worker+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { worker+: { containerSecurityContext+: containerSecurityContext } },
    // Se the maximum number of cores that the worker can use
    //
    // Default: `""`
    withCoreLimit(coreLimit): { worker+: { coreLimit: coreLimit } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { worker+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { worker+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { worker+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { worker+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { worker+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { worker+: { customStartupProbe+: customStartupProbe } },
    // Set the memory limit for the worker daemon
    //
    // Default: `""`
    withDaemonMemoryLimit(daemonMemoryLimit): { worker+: { daemonMemoryLimit: daemonMemoryLimit } },
    // Set a custom working directory for the application
    //
    // Default: `""`
    withDir(dir): { worker+: { dir: dir } },
    // Deploy worker resources
    //
    // Default: `true`
    withEnabled(enabled): { worker+: { enabled: enabled } },
    // The name of an existing ConfigMap with your custom configuration for workers
    //
    // Default: `""`
    withExistingConfigmap(existingConfigmap): { worker+: { existingConfigmap: existingConfigmap } },
    // Specify the port where the running jobs inside the workers listens
    withExtraContainerPorts(extraContainerPorts): { worker+: { extraContainerPorts: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] } },
    // Specify the port where the running jobs inside the workers listens
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainerPortsMixin(extraContainerPorts): { worker+: { extraContainerPorts+: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] } },
    // An array to add extra env vars
    withExtraEnvVars(extraEnvVars): { worker+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing ConfigMap containing extra env vars for worker nodes
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { worker+: { extraEnvVarsCM: extraEnvVarsCM } },
    // An array to add extra env vars
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { worker+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Name of existing Secret containing extra env vars for worker nodes
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { worker+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Optionally specify extra list of volumesClaimTemplates for the worker statefulset
    withExtraVolumeClaimTemplates(extraVolumeClaimTemplates): { worker+: { extraVolumeClaimTemplates: if std.isArray(v=extraVolumeClaimTemplates) then extraVolumeClaimTemplates else [extraVolumeClaimTemplates] } },
    // Optionally specify extra list of volumesClaimTemplates for the worker statefulset
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeClaimTemplatesMixin(extraVolumeClaimTemplates): { worker+: { extraVolumeClaimTemplates+: if std.isArray(v=extraVolumeClaimTemplates) then extraVolumeClaimTemplates else [extraVolumeClaimTemplates] } },
    // Optionally specify extra list of additional volumeMounts for the master container(s)
    withExtraVolumeMounts(extraVolumeMounts): { worker+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumeMounts for the master container(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { worker+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Optionally specify extra list of additional volumes for the worker pod(s)
    withExtraVolumes(extraVolumes): { worker+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Optionally specify extra list of additional volumes for the worker pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { worker+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Add deployment host aliases
    withHostAliases(hostAliases): { worker+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add deployment host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { worker+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Add initContainers to the worker pods.
    withInitContainers(initContainers): { worker+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Add initContainers to the worker pods.
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { worker+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Set options for the JVM in the form `-Dx=y`
    //
    // Default: `""`
    withJavaOptions(javaOptions): { worker+: { javaOptions: javaOptions } },
    // for the worker container(s) to automate configuration before or after startup
    withLifecycleHooks(lifecycleHooks): { worker+: { lifecycleHooks: lifecycleHooks } },
    // for the worker container(s) to automate configuration before or after startup
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { worker+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { worker+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { worker+: { livenessProbe+: livenessProbe } },
    // Set the maximum memory the worker is allowed to use
    //
    // Default: `""`
    withMemoryLimit(memoryLimit): { worker+: { memoryLimit: memoryLimit } },
    withNetworkPolicy(networkPolicy): { worker+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { worker+: { networkPolicy+: networkPolicy } },
    withNodeAffinityPreset(nodeAffinityPreset): { worker+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { worker+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Spark worker node labels for pod assignment
    withNodeSelector(nodeSelector): { worker+: { nodeSelector: nodeSelector } },
    // Spark worker node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { worker+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { worker+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { worker+: { pdb+: pdb } },
    // Spark worker pod affinity preset. Ignored if `worker.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { worker+: { podAffinityPreset: podAffinityPreset } },
    // Annotations for pods in StatefulSet
    withPodAnnotations(podAnnotations): { worker+: { podAnnotations: podAnnotations } },
    // Annotations for pods in StatefulSet
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { worker+: { podAnnotations+: podAnnotations } },
    // Spark worker pod anti-affinity preset. Ignored if `worker.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { worker+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Extra labels for pods in StatefulSet
    withPodLabels(podLabels): { worker+: { podLabels: podLabels } },
    // Extra labels for pods in StatefulSet
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { worker+: { podLabels+: podLabels } },
    // Statefulset Pod Management Policy Type
    //
    // Default: `"OrderedReady"`
    withPodManagementPolicy(podManagementPolicy): { worker+: { podManagementPolicy: podManagementPolicy } },
    withPodSecurityContext(podSecurityContext): { worker+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { worker+: { podSecurityContext+: podSecurityContext } },
    // worker pods' priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { worker+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { worker+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { worker+: { readinessProbe+: readinessProbe } },
    // Number of spark workers (will be the minimum number when autoscaling is enabled)
    //
    // Default: `2`
    withReplicaCount(replicaCount): { worker+: { replicaCount: replicaCount } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { worker+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { worker+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if worker.resources is set (worker.resources is recommended for production).
    //
    // Default: `"small"`
    withResourcesPreset(resourcesPreset): { worker+: { resourcesPreset: resourcesPreset } },
    // Name of the k8s scheduler (other than default) for worker pods
    //
    // Default: `""`
    withSchedulerName(schedulerName): { worker+: { schedulerName: schedulerName } },
    // Add additional sidecar containers to the worker pod(s)
    withSidecars(sidecars): { worker+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Add additional sidecar containers to the worker pod(s)
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { worker+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { worker+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { worker+: { startupProbe+: startupProbe } },
    // Seconds Redmine pod needs to terminate gracefully
    //
    // Default: `""`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { worker+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Spark worker tolerations for pod assignment
    withTolerations(tolerations): { worker+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Spark worker tolerations for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { worker+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology Spread Constraints for pod assignment spread across your cluster among failure-domains. Evaluated as a template
    withTopologySpreadConstraints(topologySpreadConstraints): { worker+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology Spread Constraints for pod assignment spread across your cluster among failure-domains. Evaluated as a template
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { worker+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { worker+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { worker+: { updateStrategy+: updateStrategy } },
  },
}

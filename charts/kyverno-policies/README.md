# kyverno-policies

![Version: 0.46.10](https://img.shields.io/badge/Version-0.46.10-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: v1.16.4](https://img.shields.io/badge/AppVersion-v1.16.4-informational?style=flat-square)

OSC Kyverno policies deployment

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| treydock |  |  |

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://kyverno.github.io/kyverno/ | kyverno-policies | 3.6.4 |
| https://osc.github.io/osc-helm-charts/ | osc-common | 0.14.2 |

## Policies

### Table of Contents
* [Pod policies](#pod-policies)
  * [Validating policies](#validating-policies)
  * [Mutate policies](#mutate-policies)
* [PersistentVolumeClaim policies](#persistentvolumeclaim-policies)
  * [Validating policies](#validating-policies-1)
  * [Mutate policies](#mutate-policies-1)
* [StatefulSet policies](#statefulset-policies)
  * [Validating policies](#validating-policies-2)
  * [Mutate policies](#mutate-policies-2)
* [Ingress policies](#ingress-policies)
  * [Mutate policies](#mutate-policies-3)
  * [Validating policies](#validating-policies-3)
* [Service policies](#service-policies)
  * [Validating policies](#validating-policies-4)
* [Namespace policies](#namespace-policies)
  * [Validating policies](#validating-policies-5)
* [PAAS policies](#paas-policies)
  * [Validating policies](#validating-policies-6)
  * [Mutate policies](#mutate-policies-4)
* [User policies](#user-policies)
  * [Validating policies](#validating-policies-7)
* [Infrastructure policies](#infrastructure-policies)
  * [Mutate policies](#mutate-policies-5)

### Pod policies

#### Validating policies

* [authorized-registries](templates/authorized-registries.yaml)
  * Rules
    * Validates that images come from authorized registries for user namespaces
    * Validates that images come from authorized registries for webservice namespaces
    * Validates that images come from authorized registries for PAAS namespaces
  * Applies to: Pod in user-?* namespaces, webservice namespaces, and PAAS namespaces

* [block-images-with-volumes](templates/block-images-with-volumes.yaml)
  * Rules
    * Blocks pods that use images containing built-in volumes
  * Applies to: Pod

* [disallow-container-sock-mounts](templates/disallow-container-sock-mounts.yaml)
  * Rules
    * Validates that Docker Unix socket is not mounted
    * Validates that Containerd Unix socket is not mounted
    * Validates that CRI-O Unix socket is not mounted
  * Applies to: Pod

* [disallow-nfs](templates/disallow-nfs.yaml)
  * Rules
    * Validates that NFS volumes are not used in pods
  * Applies to: Pod

* [pod-account-validation](templates/pod-account-validation.yaml)
  * Rules
    * Validates pod account labels and authorization for user namespaces
    * Validates pod account authorization for PAAS namespaces
  * Applies to: Pod in user-?* namespaces and PAAS namespaces

* [pod-groups-validation](templates/pod-groups-validation.yaml)
  * Rules
    * Validates pod supplemental groups authorization for user namespaces
  * Applies to: Pod in user-?* namespaces

* [pod-host-port](templates/pod-host-port.yaml)
  * Rules
    * Blocks pods with host port configuration in user namespaces
    * Blocks pods with host port configuration in PAAS namespaces
  * Applies to: Pod in user-?* namespaces and PAAS namespaces

* [pod-lifetime](templates/pod-lifetime.yaml)
  * Rules
    * Validates pod lifetime annotation requirement for user namespaces
    * Validates pod lifetime does not exceed 24h limit for user namespaces
  * Applies to: Pod in user-?* namespaces

* [pod-nodeselector](templates/pod-nodeselector.yaml)
  * Rules
    * Validates pod node selector for user namespaces
    * Validates pod node selector for webservice namespaces
    * Validates pod node selector for PAAS namespaces
  * Applies to: Pod in user-?* namespaces, webservice namespaces, and PAAS namespaces

* [pod-resources](templates/pod-resources.yaml)
  * Rules
    * Validates pod resource requests and limits for user namespaces
    * Validates pod resource requests and limits for webservice namespaces
    * Validates pod resource limits do not exceed maximum for user namespaces
    * Validates pod resource limits do not exceed maximum for webservice namespaces except Dynamo workers
  * Applies to: Pod in user-?* namespaces and webservice namespaces

* [pod-service-account-validation](templates/pod-service-account-validation.yaml)
  * Rules
    * Validates webservice pods require a service account for access
    * Validates webservice pods have valid service account UID/GID
    * Validates webservice pods have valid service account groups
    * Validates PAAS pods have valid service account UID/GID
    * Validates PAAS pods have valid service account groups
  * Applies to: Pod in webservice and PAAS namespaces

* [pod-user-validation](templates/pod-user-validation.yaml)
  * Rules
    * Validates pod has valid user UID for user namespaces
    * Validates pod has valid user GID for user namespaces
    * Validates pod has valid group GID for user namespaces
  * Applies to: Pod in user-?* namespaces

* [restrict-adding-capabilities](templates/restrict-adding-capabilities.yaml)
  * Rules
    * Validate only IPC_LOCK and SYS_RESOURCE are allowed for Dynamo workers
  * Applies to: Pod in Dynamo webservice namespaces

* [restrict-host-path](templates/restrict-host-path.yaml)
  * Rules
    * Validates that HostPath volumes are not allowed in user namespaces
    * Validates that HostPath volumes are not allowed in webservice namespaces
    * Validates that HostPath volumes are not allowed in PAAS namespaces
  * Applies to: Pod in user-?* namespaces, webservice namespaces, and PAAS namespaces

* [restrict-registries](templates/restrict-registries.yaml)
  * Rules
    * Validates that Pods cannot use images from the docker.io registry
  * Applies to: Pod

#### Mutate policies

* [add-account](templates/add-account.yaml)
  * Rules
    * Adds account label to pods in PAAS namespace
  * Applies to: PAAS namespace

* [add-mig-gpu](templates/add-mig-gpu.yaml)
  * Rules
    * Adds MIG resource request if using generic `nvidia.com/gpu` request
    * Removes GPU nodeselector from pods
  * Applies to: Pod

* [add-image-pull-secret](templates/add-image-pull-secret.yaml)
  * Rules
    * Adds image pull secret to pods in PAAS namespace
  * Applies to: PAAS namespace

* [add-nodeselector](templates/add-nodeselector.yaml)
  * Rules
    * Adds ondemand nodeselector to pods in user namespaces
    * Adds webservices nodeselector to pods in webservice namespaces
    * Adds paas nodeselector to pods in PAAS namespaces
  * Applies to: Pod in user-?* namespaces, webservice namespaces or PAAS namespaces

* [add-receiver](templates/add-receiver.yaml)
  * Rules
    * Adds receiver label to webservice resources based on namespace receiver
  * Applies to: Pod, Deployment, StatefulSet, Job, Service, Ingress in webservice namespace with `receiver` set

* [add-service-account](templates/add-service-account.yaml)
  * Rules
    * Adds service account security context to webservice pods
    * Adds service account security context to PAAS pods
  * Applies to: Pod in webservice and PAAS namespaces

### PersistentVolumeClaim policies

#### Validating policies

* [pvc-service-account](templates/pvc-service-account.yaml)
  * Rules
    * Validates that PVC using local-home, local-ess or local-scratch storage classes require a service account label to be set for webservices
    * Validates that PVC using local-home, local-ess or local-scratch storage classes require correct UID and GID annotations
    * Validates that PVC using local-ess or local-scratch storage classes require a fileset annotation to be set
    * Validates that PVC using local-home storage classes require a home annotation to be set
    * Validates that PVC using local-ess or local-scratch storage classes cannot use PDE filesets with volume permissions
    * Validates that PVC using local-ess or local-scratch storage classes require a valid fileset annotation for webservice namespaces
    * Validates that PVC using local-ess or local-scratch storage classes require a valid fileset annotation for PAAS namespaces
    * Validates that PVC using local-home storage classes require a valid home annotation for webservice namespaces
    * Validates that PVC using local-home  storage classes require a valid home annotation for PAAS namespaces
  * Applies to: PersistentVolumeClaim in webservice and PAAS namespaces with local-home, local-ess or local-scratch storage classes

* [restrict-storageclass](templates/restrict-storageclass.yaml)
  * Rules
    * Validates that PVC in webservice namespaces must use valid storage classes
    * Validates that PVC in PAAS namespaces must use valid storage classes
    * Validates that StatefulSet in webservice namespaces must use valid storage classes
    * Validates that StatefulSet in PAAS namespaces must use valid storage classes
  * Applies to: PersistentVolumeClaim and StatefulSet in webservice and PAAS namespaces

#### Mutate policies

* [add-pvc-service-account](templates/add-pvc-service-account.yaml)
  * Rules
    * Adds service account annotations to persistent volume claims in webservice namespaces
    * Adds service account annotations to persistent volume claims in PAAS namespaces
  * Applies to: PersistentVolumeClaim in webservice and PAAS namespaces

### StatefulSet policies

#### Validating policies

* [statefulset-service-account](templates/statefulset-service-account.yaml)
  * Rules
    * Validates that StatefulSet using PVC with local-home, local-ess or local-scratch storage classes require a service account label to be set for webservices
    * Validates that StatefulSet using PVC with local-home, local-ess or local-scratch storage classes require correct UID and GID annotations
    * Validates that StatefulSet using PVC with local-ess or local-scratch storage classes require a fileset annotation to be set
    * Validates that StatefulSet using PVC with local-ess or local-scratch storage classes cannot use PDE filesets with volume permissions
    * Validates that StatefulSet using PVC with local-ess or local-scratch storage classes require a valid fileset annotation for webservice namespaces
    * Validates that StatefulSet using PVC with local-ess or local-scratch storage classes require a valid fileset annotation for PAAS namespaces
    * Validates that StatefulSet using PVC with local-home storage classes require a home annotation to be set
    * Validates that StatefulSet using PVC with local-home storage classes require a valid home annotation for webservice namespaces
    * Validates that StatefulSet using PVC with local-home storage classes require a valid home annotation for PAAS namespaces
  * Applies to: StatefulSet in webservice and PAAS namespaces with local-home, local-ess or local-scratch storage classes

#### Mutate policies

* [add-statefulset-service-account](templates/add-statefulset-service-account.yaml)
  * Rules
    * Adds service account annotations to statefulset volume claim templates in webservice namespaces
    * Adds service account annotations to statefulset volume claim templates in PAAS namespaces
  * Applies to: StatefulSet in webservice and PAAS namespaces

### Ingress policies

#### Mutate policies

* [add-ingress-class-name](templates/add-ingress-class-name.yaml)
  * Rules
    * Adds ingress class name to ingresses in PAAS namespace
  * Applies to: Ingress in PAAS namespace

#### Validating policies

* [ingress-allowed-dns](templates/ingress-allowed-dns.yaml)
  * Rules
    * Validates that ingress DNS hosts are in the allowed list
  * Applies to: Ingress in PAAS namespace

* [ingress-annotations](templates/ingress-annotations.yaml)
  * Rules
    * Validates that external-dns annotations are not used
  * Applies to: Ingress in PAAS namespace

* [ingress-require-tls](templates/ingress-require-tls.yaml)
  * Rules
    * Validates that ingresses have TLS configured
  * Applies to: Ingress

* [no-ingress](templates/no-ingress.yaml)
  * Rules
    * Blocks ingress in user namespaces
  * Applies to: Ingress in user-?* namespaces

### Service policies

#### Validating policies

* [no-localhost-service](templates/no-localhost-service.yaml)
  * Rules
    * Blocks ExternalName services pointing to localhost
  * Applies to: Service of type ExternalName

* [restrict-external-ips](templates/restrict-external-ips.yaml)
  * Rules
    * Validates that Services cannot use externalIPs
  * Applies to: Service

* [service-types](templates/service-types.yaml)
  * Rules
    * Validates that Services in all namespaces cannot be of type LoadBalancer (except in ingress-nginx namespace)
    * Validates that Services in PAAS namespaces cannot be of type ExternalName
    * Validates that Services in PAAS namespaces cannot be of type NodePort (unless explicitly allowed)
  * Applies to: Service

### Namespace policies

#### Validating policies

* [namespace-account](templates/namespace-account.yaml)
  * Rules
    * Validates that namespaces have an account label set when they have the paas role
    * Validates that namespaces have valid account authorization when they have the paas role
  * Applies to: Namespace with paas role

* [namespace-role](templates/namespace-role.yaml)
  * Rules
    * Validates that namespaces have a role label set
  * Applies to: Namespace (excluding default, user-*, and kube-* namespaces)

* [namespace-service-account](templates/namespace-service-account.yaml)
  * Rules
    * Validates that namespaces have a service account label set when they have the paas role
  * Applies to: Namespace with paas role

### KeycloakClient policies

#### Validating policies

* [keycloakclient](templates/keycloakclient.yaml)
  * Rules
    * Validates the PAAS KeycloakClient redirectUris are allowed based on the PAAS namespace allowedDNS
  * Applies to: KeycloakClient resources in PAAS namespaces

### PAAS policies

#### Mutate policies

* [add-annotations](templates/add-annotations.yaml)
  * Rules
    * Adds prometheus.io/scrape=false annotation to PAAS pods and services
    * Adds cert-manager.io/cluster-issuer annotation to PAAS ingresses
    * Adds prometheus.io/probe_skip=true annotation to Dynamo worker services
  * Applies to: Pod, Service in PAAS namespace and Ingress in PAAS namespace and Services for Dynamo

* [add-role](templates/add-role.yaml)
  * Rules
    * Adds osc.edu/role=paas label to PAAS pods, deployments, statefulsets, jobs, services, and ingresses
  * Applies to: Pod, Deployment, StatefulSet, Job, Service, Ingress in PAAS namespace

#### Validating policies

* [role-validation](templates/role-validation.yaml)
  * Rules
    * Validates that pods, services, and ingresses in PAAS namespaces must have the role label set to 'paas'
  * Applies to: Pod, Service, and Ingress in PAAS namespaces

### User policies

#### Validating policies

* [disallow-pvc](templates/disallow-pvc.yaml)
  * Rules
    * Blocks PersistentVolumeClaim creation in user namespaces
    * Blocks Pod usage of PersistentVolumeClaims in user namespaces
    * Blocks StatefulSet usage of volumeClaimTemplates in user namespaces
  * Applies to: Pod, PersistentVolumeClaim, and StatefulSet in user-?* namespaces

### Infrastructure policies

#### Mutate policies

* [mutate-calico-registry](templates/mutate-calico-registry.yaml)
  * Rules
    * Mutates calico container images to use the internal registry in kube-system namespace
    * Mutates calico initContainer images to use the internal registry in kube-system namespace
    * Adds image pull secrets to calico containers in kube-system namespace
  * Applies to: Pod in kube-system namespace with calico-* k8s-app label

## Values

| Key | Description | Default |
|-----|-------------|---------|
| global |  | `{}` |
| allowImageVolumes.appNames | Pods where `app.kubernetes.io/name` is allowed to have volumes in the image | `["prometheus","postgresql","minio","silo"]` |
| allowLoadBalancer.namespaces | Namespaces allowed to use LoadBalancer services | `["ingress-nginx","openchami"]` |
| keycloakclient.allowAccessTokenLifespan.namespaces | Namespaces allowed to set accessTokenLifespan in KeycloakClient resources | `["openchami"]` |
| users.allowHostPaths | Allowed host paths for user namespaces | `["/var/lib/sss/pipes","/etc/sssd","/etc/nsswitch.conf","/etc/pam.d","/etc/slurm","/var/run/munge/munge.socket.2","/users/?*","/fs/?*","/apps/?*","/nfsroot/?*"]` |
| users.authorizedRegistries | Authorized registries for user namespaces | `["docker-registry.osc.edu","docker-registry-test.osc.edu"]` |
| webservices.allowHostPaths | Allowed host paths for webservices | `["/var/lib/sss/pipes","/etc/sssd","/etc/nsswitch.conf","/etc/slurm","/var/run/munge/munge.socket.2","/users/?*","/fs/?*"]` |
| webservices.authorizedRegistries | Authorized registries for webservices | `["docker-registry.osc.edu","docker-registry-test.osc.edu","quay.io/oauth2-proxy/oauth2-proxy"]` |
| webservices.validNodeSelector | Allowed node selectors for webservices | `["infrastructure","webservices"]` |
| webservices.validStorageClass | Allowed storage classes for webservices | `["local-ess","local-path","webservices-nfs-client"]` |
| paas.allowHostPaths | Allowed host paths for PAAS namespaces | `["/var/lib/sss/pipes","/etc/sssd","/etc/nsswitch.conf","/etc/slurm","/var/run/munge/munge.socket.2","/users/?*","/fs/?*"]` |
| paas.authorizedRegistries | Authorized registries for PAAS namespaces | `["docker-registry.osc.edu","docker-registry-test.osc.edu","quay.io/oauth2-proxy/oauth2-proxy"]` |
| paas.validNodeSelector | Allowed node selectors for PAAS namespaces | `["paas"]` |
| paas.certManagerClusterIssuer | The cert-manager cluster issuer for PAAS namespaces | `"letsencrypt"` |
| paas.ingressClassName | The Ingress class name for PAAS namespaces | `"nginx"` |
| paas.validStorageClass.paas | Allow storage classes for PAAS namespaces | `["local-ess"]` |
| paas.validStorageClass.paasStaff | Allowed storage classes for staff PAAS namespaces | `["local-ess","local-path","paas-nfs-client"]` |
| kyverno-policies.podSecurityStandard | Pod Security Standard profile (`baseline`, `restricted`, `privileged`, `custom`). For more info https://kyverno.io/policies/pod-security. | `"restricted"` |
| kyverno-policies.includeOtherPolicies | Additional policies to include from `other`. | `["require-non-root-groups"]` |
| kyverno-policies.podSecuritySeverity | Pod Security Standard (`low`, `medium`, `high`). | `"medium"` |
| kyverno-policies.validationFailureAction | Validation failure action (`Audit`, `Enforce`). For more info https://kyverno.io/docs/policy-types/cluster-policy/validate. | `"Enforce"` |
| kyverno-policies.nameOverride |  | `nil` |
| kyverno-policies.customLabels | Additional labels | `{}` |

### Dynamo policies

#### Mutate policies

* [add-dynamo-resources](templates/add-dynamo-resources.yaml)
  * Rules
    * Add resource requests and limits to `wait-for-leader*` init container
  * Applies to: Pod in namespaces using Dynamo

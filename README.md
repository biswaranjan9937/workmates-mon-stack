
# workmates-mon-stack Helm Chart

This Helm chart deploys a comprehensive monitoring and logging stack on Kubernetes. It is designed to be a complete observability solution, bundling Prometheus for metrics, Loki for logs, and Grafana for visualization and dashboards.

This chart is pre-configured for deployment on AWS EKS and includes support for:
*   **Prometheus**: For collecting and storing metrics.
*   **Loki**: For log aggregation.
*   **Grafana**: For visualizing metrics and logs with pre-configured dashboards.
*   **Alloy**: As an alternative for collecting telemetry data.
*   **Log shippers**: Support for Promtail, Fluent-bit, Filebeat, and Logstash.
*   **AWS Integration**: Uses EFS for persistent storage and IAM Roles for Service Accounts (IRSA) to allow Loki to store logs in an S3 bucket.

## Prerequisites

*   Kubernetes 1.19+
*   Helm 3.7+ installed.
*   An existing AWS EFS file system for persistent storage.
*   An existing AWS S3 bucket for Loki to store logs.
*   IAM Roles for Service Accounts (IRSA) for the AWS EBS and EFS CSI drivers to enable dynamic volume provisioning.
*   An existing AWS IAM Role for Service Account (IRSA) for loki pod that grants pods access to the S3 bucket.

## Installation

1.  Clone the repository or package the chart.
2.  Update the `values.yaml` file with your environment-specific configurations, especially for AWS resources. You must provide your `fileSystemId` for EFS and the `role-arn` for the service account.
3.  Install the chart using Helm:

```sh
helm install [RELEASE_NAME] . --namespace [YOUR_NAMESPACE]
```

For example:

```sh
helm install my-monitoring-stack . --namespace monitoring
```

## Configuration

The following table lists the key configurable parameters of the `workmates-mon-stack` chart and their default values.

| Parameter | Description | Default |
| --- | --- | --- |
| `fileSystemId` | **Required.** The AWS EFS file system ID used for persistent storage for Grafana and Loki. | `fs-07e890b1423cf5ee1` |

### Loki

| Parameter | Description | Default |
| --- | --- | --- |
| `loki.enabled` | Enable or disable the Loki deployment. | `true` |
| `loki.persistence.enabled` | Enable persistence for Loki. If `true`, it will use the configured EFS/EBS storage. This should be `false` when using S3 as the `object_store`. | `false` |
| `loki.persistence.pv_type` | The type of persistent volume for Loki. Set to `ebs` or `efs`. | `efs` |
| `loki.serviceAccount.annotations.eks\.amazonaws\.com/role-arn` | **Required.** The ARN of the IAM role for the service account that allows Loki to write to S3. | `arn:aws:iam::663880399834:role/iam-role-for-obs-cluster-sa` |
| `loki.config.storage_config.aws.s3` | The S3 bucket URL for storing Loki logs. | `s3://s3-bucket-for-loki-logs` |
| `loki.config.storage_config.aws.bucketnames` | The S3 bucket name. | `s3-bucket-for-loki-logs` |
| `loki.config.storage_config.aws.region` | The AWS region of the S3 bucket. | `ap-south-1` |
| `loki.config.schema_config.configs[0].object_store` | The object store for Loki. Set to `s3` for S3 storage or `filesystem` for EFS/EBS. | `s3` |

### Grafana

| Parameter | Description | Default |
| --- | --- | --- |
| `grafana.enabled` | Enable or disable the Grafana deployment. | `true` |
| `grafana.persistence.enabled` | Enable persistence for Grafana. If `true`, it will use the configured EFS storage. | `true` |
| `grafana.persistence.size` | The size of the persistent volume for Grafana. | `9Gi` |
| `grafana.persistence.pv_type` | The type of persistent volume for Grafana. Set to `ebs` or `efs`. | `efs` |
| `grafana.adminPassword` | The initial password for the Grafana `admin` user. | `biswa8342` |

### Prometheus

| Parameter | Description | Default |
| --- | --- | --- |
| `prometheus.enabled` | Enable or disable the Prometheus deployment. | `true` |
| `prometheus.server.persistentVolume.enabled` | Enable persistence for the Prometheus server. | `true` |
| `prometheus.server.persistentVolume.size` | The size of the persistent volume for Prometheus. | `8Gi` |
| `prometheus.server.persistentVolume.pv_type` | The type of persistent volume for Prometheus. Set to `ebs` or `efs`. | `ebs` |
| `prometheus.kube-state-metrics.enabled` | Enable or disable the `kube-state-metrics` sub-chart. | `true` |
| `prometheus-blackbox-exporter.enabled` | Enable or disable the Prometheus Blackbox Exporter. | `true` |

### Log Shippers

| Parameter | Description | Default |
| --- | --- | --- |
| `promtail.enabled` | Enable or disable Promtail for shipping logs to Loki. | `false` |
| `fluent-bit.enabled` | Enable or disable Fluent-bit for shipping logs. | `false` |
| `filebeat.enabled` | Enable or disable Filebeat for shipping logs to Logstash. | `false` |
| `logstash.enabled` | Enable or disable Logstash for processing logs. | `false` |

### Alloy

| Parameter | Description | Default |
| --- | --- | --- |
| `alloy.enabled` | Enable or disable Grafana Alloy for telemetry collection. | `true` |

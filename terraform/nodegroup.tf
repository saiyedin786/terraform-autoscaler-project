#############################################
# EKS Managed Node Group
#############################################

resource "aws_eks_node_group" "main" {

  cluster_name    = aws_eks_cluster.eks.name
  node_group_name = "${var.project_name}-node-group"
  node_role_arn   = aws_iam_role.node_group_role.arn

  subnet_ids = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]

  ami_type       = "AL2023_x86_64_STANDARD"
  capacity_type  = "ON_DEMAND"
  instance_types = [var.instance_type]
  disk_size      = var.disk_size

  scaling_config {

    desired_size = var.desired_capacity
    min_size     = var.min_capacity
    max_size     = var.max_capacity

  }

  update_config {

    max_unavailable = 1

  }

  labels = {

    role = "application"

  }

  tags = merge(
    var.tags,
    {

      Name = "${var.project_name}-node-group"

      # Required by Cluster Autoscaler
      "k8s.io/cluster-autoscaler/enabled"             = "true"
      "k8s.io/cluster-autoscaler/${var.cluster_name}" = "owned"

    }
  )

  depends_on = [

    aws_eks_cluster.eks,

    aws_iam_role_policy_attachment.worker_node_policy,

    aws_iam_role_policy_attachment.cni_policy,

    aws_iam_role_policy_attachment.ecr_readonly,

    aws_iam_role_policy_attachment.ssm_core,

    aws_iam_role_policy_attachment.cloudwatch_agent

  ]
}
#############################################
# EKS Cluster
#############################################

resource "aws_eks_cluster" "eks" {

  name     = var.cluster_name
  role_arn = aws_iam_role.eks_cluster_role.arn
  version  = var.kubernetes_version

  vpc_config {

    subnet_ids = [

      aws_subnet.private_1.id,
      aws_subnet.private_2.id,

      aws_subnet.public_1.id,
      aws_subnet.public_2.id

    ]

    endpoint_private_access = true
    endpoint_public_access  = true

    public_access_cidrs = [
      "0.0.0.0/0"
    ]
  }

  enabled_cluster_log_types = [

    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"

  ]

  depends_on = [

    aws_iam_role_policy_attachment.cluster_policy,
    aws_iam_role_policy_attachment.vpc_resource_controller

  ]

  tags = merge(

    var.tags,

    {

      Name = var.cluster_name

    }

  )
}



##########################################################
# IAM OIDC Provider
##########################################################

data "tls_certificate" "eks" {

  url = data.aws_eks_cluster.eks.identity[0].oidc[0].issuer

}

resource "aws_iam_openid_connect_provider" "eks" {

  client_id_list = [

    "sts.amazonaws.com"

  ]

  thumbprint_list = [

    data.tls_certificate.eks.certificates[0].sha1_fingerprint

  ]

  url = data.aws_eks_cluster.eks.identity[0].oidc[0].issuer

  tags = merge(

    var.tags,

    {

      Name = "${var.project_name}-oidc"

    }

  )

}


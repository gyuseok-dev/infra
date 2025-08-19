variable "aws_region" {
  description = "AWS 지역"
  type        = string
  default     = "ap-northeast-2"
}

variable "instance_name" {
  description = "EC2 인스턴스 이름"
  type        = string
  default     = "my-web-server"
}
# AWS EC2 Infrastructure with Terraform

이 레포지토리는 Terraform을 사용하여 AWS에 t3.micro EC2 인스턴스를 생성하는 Infrastructure as Code 프로젝트입니다.

## 📋 요구사항

- Terraform >= 1.0
- AWS CLI 구성 (AWS 자격 증명 설정)
- AWS 계정 및 적절한 권한

## 🏗️ 인프라 구성

- **EC2 Instance**: t3.micro (프리 티어)
- **AMI**: 최신 Amazon Linux 2
- **Security Group**: SSH(22), HTTP(80) 포트 개방
- **VPC**: 기본 VPC 사용
- **Region**: ap-northeast-2 (서울)

## 🚀 사용 방법

### 1. AWS 자격 증명 설정

```bash
aws configure
```

또는 환경 변수 설정:

```bash
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="ap-northeast-2"
```

### 2. Terraform 초기화

```bash
cd infra
terraform init
```

### 3. 계획 확인

```bash
terraform plan
```

### 4. 인프라 배포

```bash
terraform apply
```

### 5. 인프라 제거

```bash
terraform destroy
```

## 🔧 커스터마이징

`variables.tf` 파일을 수정하거나 `terraform.tfvars` 파일을 생성하여 변수값을 변경할 수 있습니다:

```hcl
# terraform.tfvars
aws_region    = "us-east-1"
instance_name = "my-custom-server"
```

## 📤 출력값

배포 완료 후 다음 정보들이 출력됩니다:

- `instance_id`: EC2 인스턴스 ID
- `instance_public_ip`: 퍼블릭 IP 주소
- `instance_public_dns`: 퍼블릭 DNS 이름
- `security_group_id`: 보안 그룹 ID

## 🔒 보안 참고사항

- 기본적으로 SSH(22번 포트)가 모든 IP(0.0.0.0/0)에서 접근 가능하도록 설정되어 있습니다
- 프로덕션 환경에서는 특정 IP 대역으로 제한하는 것을 권장합니다
- Key Pair는 별도로 생성하여 설정해야 합니다

## 📁 파일 구조

```
infra/
├── main.tf          # 메인 Terraform 설정
├── variables.tf     # 변수 정의
├── outputs.tf       # 출력값 정의
├── .gitignore       # Git 무시 파일
└── README.md        # 이 파일
```
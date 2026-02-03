# ============================================
# USE CASE 2: Multi-region avec provider alias
# Region: us-east-1 (via provider override)
# ============================================

resource "aws_vpc" "us" {
  provider   = aws.us  # ← Provider override
  cidr_block = "10.1.0.0/16"
  
  tags = {
    Name        = "us-vpc"
    Environment = "production"
    Region      = "us-east-1"
  }
}

resource "aws_subnet" "us_private" {
  provider          = aws.us
  vpc_id            = aws_vpc.us.id
  cidr_block        = "10.1.1.0/24"
  availability_zone = "us-east-1a"
  
  tags = {
    Name = "us-private-subnet"
  }
}

resource "aws_instance" "web_server_virginia" {
  provider      = aws.us  # ← Provider override
  ami           = "ami-0ff8a91507f77f867"  # US AMI
  instance_type = "t3.large"
  subnet_id     = aws_subnet.us_private.id
  
  tags = {
    Name        = "web-server-virginia"
    Environment = "production"
    Team        = "backend"
    Region      = "us-east-1"
  }
}

resource "aws_instance" "analytics_server" {
  provider      = aws.us
  ami           = "ami-0ff8a91507f77f867"
  instance_type = "c5.xlarge"  # Compute optimized, ~150€/month
  subnet_id     = aws_subnet.us_private.id
  
  tags = {
    Name        = "analytics-server"
    Environment = "production"
    Team        = "data"
  }
}

# Asia instance
resource "aws_instance" "web_server_singapore" {
  provider      = aws.asia  # ← Provider override (Asia)
  ami           = "ami-0c802847a7dd848c0"  # Singapore AMI
  instance_type = "t3.large"
  
  tags = {
    Name        = "web-server-singapore"
    Environment = "production"
    Team        = "backend"
    Region      = "ap-southeast-1"
  }
}

# ============================================
# USE CASE 1: Provider global simple
# Region: eu-west-1 (hérite du provider)
# ============================================

resource "aws_instance" "web_server_paris" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.large"  # 2 vCPU, 8GB RAM, ~145€/month
  subnet_id     = aws_subnet.public_a.id
  
  vpc_security_group_ids = [aws_security_group.web.id]
  
  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }
  
  tags = {
    Name        = "web-server-paris"
    Environment = "production"
    Team        = "backend"
    Application = "api"
  }
}

resource "aws_instance" "api_server_1" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.medium"  # 2 vCPU, 4GB RAM, ~70€/month
  subnet_id     = aws_subnet.private_a.id
  
  vpc_security_group_ids = [aws_security_group.web.id]
  
  tags = {
    Name        = "api-server-1"
    Environment = "production"
    Team        = "backend"
  }
}

resource "aws_instance" "api_server_2" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.medium"
  subnet_id     = aws_subnet.private_b.id
  
  vpc_security_group_ids = [aws_security_group.web.id]
  
  tags = {
    Name        = "api-server-2"
    Environment = "production"
    Team        = "backend"
  }
}

# Over-provisioned instance (optimization opportunity)
resource "aws_instance" "old_monolith" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.2xlarge"  # 8 vCPU, 32GB RAM, ~290€/month (overkill)
  subnet_id     = aws_subnet.private_a.id
  
  tags = {
    Name        = "old-monolith-server"
    Environment = "staging"
    Team        = "legacy"
    Status      = "deprecated"  # Should be decommissioned
  }
}

resource "aws_lb" "web" {
  name               = "web-load-balancer"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.web.id]
  subnets            = [aws_subnet.public_a.id, aws_subnet.private_b.id]
  
  tags = {
    Name        = "web-alb"
    Environment = "production"
  }
}

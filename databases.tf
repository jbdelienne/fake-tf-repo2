# ============================================
# Database in EU (production)
# Region: eu-west-1
# ============================================

resource "aws_db_instance" "postgres_prod" {
  identifier     = "postgres-production"
  engine         = "postgres"
  engine_version = "14.7"
  instance_class = "db.t3.medium"  # ~90€/month
  
  allocated_storage     = 100
  storage_encrypted     = true  # ✅ Good practice
  multi_az              = true  # ✅ High availability
  backup_retention_period = 7
  
  db_name  = "production"
  username = "admin"
  password = "changeme123"  # ⚠️ Should use secrets manager
  
  vpc_security_group_ids = [aws_security_group.web.id]
  db_subnet_group_name   = aws_db_subnet_group.main.name
  
  tags = {
    Name        = "postgres-production"
    Environment = "production"
    Team        = "backend"
  }
}

resource "aws_db_subnet_group" "main" {
  name       = "main-db-subnet-group"
  subnet_ids = [aws_subnet.private_a.id, aws_subnet.private_b.id]
  
  tags = {
    Name = "main-db-subnet-group"
  }
}

# ============================================
# Database in US (analytics)
# Region: us-east-1
# Cross-region dependency (potential latency issue)
# ============================================

resource "aws_db_instance" "postgres_analytics" {
  provider       = aws.us  # ← Different region
  identifier     = "postgres-analytics"
  engine         = "postgres"
  engine_version = "14.7"
  instance_class = "db.r5.large"  # Memory optimized, ~180€/month
  
  allocated_storage = 500
  storage_encrypted = false  # ⚠️ Security risk
  multi_az          = false  # ⚠️ No HA
  
  publicly_accessible = true  # ⚠️ CRITICAL SECURITY RISK
  
  tags = {
    Name        = "postgres-analytics-us"
    Environment = "production"
    Team        = "data"
  }
}

# ============================================
# USE CASE 4: Multi-cloud (GCP database)
# Provider: Google Cloud
# Region: europe-west1
# ============================================

resource "google_sql_database_instance" "gcp_postgres" {
  name             = "gcp-postgres-prod"
  database_version = "POSTGRES_14"
  region           = "europe-west1"
  
  settings {
    tier = "db-f1-micro"  # Small instance, ~10€/month
    
    ip_configuration {
      ipv4_enabled = false  # ✅ Good security
      private_network = "projects/my-project/global/networks/default"
    }
  }
  
  deletion_protection = true
}

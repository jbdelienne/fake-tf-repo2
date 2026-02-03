# Default provider (EU West 1 - Paris)
provider "aws" {
  region = "eu-west-1"
}

# US provider alias
provider "aws" {
  alias  = "us"
  region = "us-east-1"
}

# Asia provider alias
provider "aws" {
  alias  = "asia"
  region = "ap-southeast-1"
}

# GCP provider (Belgium)
provider "google" {
  project = "my-project-id"
  region  = "europe-west1"
}

# Azure provider (West Europe - Netherlands)
provider "azurerm" {
  features {}
  location = "West Europe"
}

# Scaleway provider (Paris)
provider "scaleway" {
  zone   = "fr-par-1"
  region = "fr-par"
}

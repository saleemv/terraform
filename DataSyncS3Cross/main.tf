module "crossaccount_migration" {
  source         = "./modules"
  source_buckets = var.source_buckets_root
  dest_buckets   = var.dest_buckets_root
}

variable "source_buckets_root" {
  type = list(string)
}

variable "dest_buckets_root" {
  type = list(string)
}
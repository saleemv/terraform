variable "source_buckets" {
    type = list(string)
#    default = [ "court-causelist-files" ]
}

variable "dest_buckets" {
    type = list(string)
#    default = [ "court-causelist-files-tmp" ]
}

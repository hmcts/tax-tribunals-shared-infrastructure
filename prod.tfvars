sku_name            = "Premium"
family              = "P"
capacity            = "1"
rdb_backup_enabled  = true
service_criticality = 4

#postgres_pitr = {
#  env          = "prod"
#  name         = "tax-tribunals-infrastructure-pitr"
#  restore_time = "2026-11-03T11:30:00Z"
#  import_object_ids = {
#    "DTS Platform Operations PostgreSQL Admin Access" = "ef17f368-0aa5-43d5-9264-28080f83755e"
#    "jenkins-prod-mi"                                 = "c860eaa0-74be-4731-8370-db94c5fdad81z" # Confirm ID before enabling: original value is not a valid UUID.
#    "jenkins-cftptl-intsvc-mi"                        = "ca6d5085-485a-417d-8480-c3cefa29df31"
#  }
#}
#postgres_use_pitr = false

ui = true

# The file storage backend was removed in v2.7.0. Use integrated storage (raft).
storage "raft" {
  path    = "/openbao/file"
  node_id = "node1"
}

# TLS is terminated by nginx (OpenResty) in front of this container
listener "tcp" {
  address     = "0.0.0.0:8200"
  tls_disable = true
  # Trust X-Forwarded-For from the local proxy so audit logs show the real client IP
  x_forwarded_for_authorized_addrs = "127.0.0.1/32"
}

api_addr      = "http://127.0.0.1:8200"
cluster_addr  = "http://127.0.0.1:8201"

# Recommended when using raft storage
disable_mlock = true

# Audit log (reopened on SIGHUP for log rotation)
audit "file" "file" {
  options {
    file_path = "/openbao/logs/audit.log"
  }
}

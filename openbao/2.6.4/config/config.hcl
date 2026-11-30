ui = true

storage "file" {
  path = "/openbao/file"
}

# TLS is terminated by nginx (OpenResty) in front of this container
listener "tcp" {
  address     = "0.0.0.0:8200"
  tls_disable = true
}

api_addr = "http://127.0.0.1:8200"

resource "cloudflare_zone_setting" "example_hostname_tls_setting" {
  zone_id = var.cloudflare_zone_id
  setting_id = "min_tls_version"
  value = "1.2"
}

resource "cloudflare_zone_setting" "hsts" {
  zone_id    = var.cloudflare_zone_id
  setting_id = "security_header"

  value = {
    strict_transport_security = {
      enabled            = true
      max_age            = 300
      include_subdomains = true
      nosniff            = true
      preload            = false
    }
  }
}

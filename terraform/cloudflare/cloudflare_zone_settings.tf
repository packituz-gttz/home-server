resource "cloudflare_hostname_tls_setting" "example_hostname_tls_setting" {
  zone_id = var.cloudflare_zone_id
  setting_id = "min_tls_version"
  hostname = var.domain
  value = "1.2"
}

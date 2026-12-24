resource "cloudflare_zone_setting" "example_hostname_tls_setting" {
  zone_id = var.cloudflare_zone_id
  setting_id = "min_tls_version"
  value = "1.2"
}

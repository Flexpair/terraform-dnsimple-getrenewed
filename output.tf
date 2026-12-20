output "ssl_certificate" {
  description = "The latest-expiring DNSimple certificate matching the subdomain, including its server certificate, certificate chain, root certificate, and private key. Sensitive because it contains the private key."
  value       = data.dnsimple_certificate.last_expiring
  sensitive   = true
}

output "certificate_expires_at" {
  description = "The expiration date and time of the SSL certificate."
  value       = local.certificate_expires_at
}

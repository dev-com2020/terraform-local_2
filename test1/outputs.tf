output "info" {
  value = module.moje_pliki.sciezka_do_pliku_lokalnego
}

output "haslo" {
  value = random_password.haslo.result
  sensitive = true
}
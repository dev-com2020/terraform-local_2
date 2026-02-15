output "sciezka_do_pliku_lokalnego" {
  description = "gdzie jest plik"
  value = [for f in local_file.powitanie : f.filename]
}

output "zawartosc_pliku_lokalnego" {
  description = "co jest w pliku"
  value = [for f in local_file.powitanie : f.content]
}
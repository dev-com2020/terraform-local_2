module "moje_pliki" {
  source = "./modules/file_gen"
  liczba_plikow = 3
  imie = "Anna"
  miasto = "Kielce"
}

# tu miejsce na deklarację zmiennych (przed resource)

resource "random_password" "haslo" {
    length  = 16
    special = true
    min_lower = 1
    min_upper = 1
    min_numeric = 1
    min_special = 1
    override_special = "!@#$%^&*()_+-=[]{}|;:,.<>/?"
}

resource "local_sensitive_file" "klucz" {
    content  = var.srodowisko == "prod" ? "To jest bardzo poufna informacja = ${var.sekretny_klucz}" : "To nie jest poufna informacja"
    filename = "${path.module}/klucz.txt"
    lifecycle {
      ignore_changes = [ content, ]
    }
}

# tu jest miejsce na deklarację outputów (po resource)

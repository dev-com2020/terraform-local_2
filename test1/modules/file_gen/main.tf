resource "local_file" "powitanie" {
    count = var.liczba_plikow
    content  = "Witaj świecie!! po raz ${count.index + 1}"
    filename = "${path.module}/powitanie_${count.index + 1}.txt"  
    lifecycle {
    #   create_before_destroy = true
        prevent_destroy = false
    }
}

resource "local_file" "notatka" {
    content  = <<EOT
Cześć ${var.imie}!
Mieszkasz w ${var.miasto}.
To jest moja notatka powstała w ${timestamp()}.
EOT
    filename = "${path.module}/notatka.txt"  
    lifecycle {
      precondition {
        condition = length(var.miasto) >= 5
        error_message = "miasto musi mieć minimum 5 znaków"
      }

      # postcondition {
      #   condition = fileexists(self.filename)
      #   error_message = "Plik notatka.txt nie został utworzony"
      # }
    }
}
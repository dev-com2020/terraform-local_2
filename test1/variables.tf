
variable "wiek" {
  type = number
  default = 30
}

variable "czy_studiuje" {
  type = bool
  default = false
}

variable "ulubione_kolory" {
  type = list(string)
  default = ["niebieski", "zielony"]
}

variable "adres" {
  type = map(string)
  default = {
    ulica = "Kwiatowa 5"
    miasto = "Warszawa"
    kod_pocztowy = "00-001"
  }
}

variable "sekretny_klucz" {
  type = string
  sensitive = true
}

variable "srodowisko" {
  type = string
  description = "dev/test/prod"
}

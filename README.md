# InterestHub

Aplikacja Rails do zarządzania zainteresowaniami użytkowników z relacją wiele-do-wielu.

## Wymagania

- Ruby 3.4.6
- Rails 8.1.0
- SQLite3

## Instalacja

1. Zainstaluj zależności:
   ```
   bundle install
   ```

2. Przygotuj bazę danych:
   ```
   rails db:migrate
   rails db:seed
   ```

3. Uruchom serwer:
   ```
   rails server
   ```

Aplikacja będzie dostępna pod http://localhost:3000.

## Funkcjonalności

- Rejestracja i logowanie użytkowników (Devise)
- Wyświetlanie listy zainteresowań
- Szczegóły zainteresowań z listą użytkowników
- Profil użytkownika z listą zainteresowań
- Dodawanie/usuwanie zainteresowań (Turbo Frames)

## Testy

Uruchom testy:
```
rails test
```

## Deployment

Użyj Kamal dla deploymentu (już skonfigurowany w config/deploy.yml).

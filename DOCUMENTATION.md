# Szczegółowy Opis Aplikacji InterestHub

## Wprowadzenie

InterestHub to aplikacja webowa zbudowana w Ruby on Rails, umożliwiająca użytkownikom zarządzanie swoimi zainteresowaniami. Użytkownicy mogą się rejestrować, logować, tworzyć nowe zainteresowania, dołączać do istniejących oraz usuwać je. Aplikacja wykorzystuje relację wiele-do-wielu między użytkownikami a zainteresowaniami, z automatycznym usuwaniem zainteresowań bez użytkowników.

## Technologie i Narzędzia

- **Ruby on Rails 8.1.0**: Framework do budowy aplikacji webowej.
- **SQLite3**: Baza danych dla środowiska deweloperskiego.
- **Devise**: Gem do autentyfikacji użytkowników (rejestracja, logowanie, hasła).
- **Turbo Rails**: Dla dynamicznych aktualizacji strony bez pełnego przeładowania (Turbo Frames).
- **Bootstrap 5.3.3**: Framework CSS dla responsywnego designu.
- **Cuprite**: Driver dla testów systemowych (headless browser).
- **Capybara**: Narzędzie do testów integracyjnych.
- **Propshaft**: Dla zarządzania assetami.

## Struktura Projektu

Projekt jest zorganizowany zgodnie ze standardami Rails:

- **app/**: Główny kod aplikacji.
  - **controllers/**: Kontrolery obsługujące żądania HTTP.
  - **models/**: Modele danych i logika biznesowa.
  - **views/**: Szablony HTML dla interfejsu użytkownika.
  - **assets/stylesheets/**: Style CSS.
- **config/**: Konfiguracja aplikacji (routes, baza danych).
- **db/**: Migracje i seed danych.
- **test/**: Testy jednostkowe, integracyjne i systemowe.
- **Gemfile**: Zależności Ruby.

## Modele Danych

### User (Użytkownik)
- **Pola**: id, name, email, encrypted_password, timestamps.
- **Relacje**: has_many :user_interests, has_many :interests (through :user_interests).
- **Walidacje**: presence i uniqueness dla email, presence dla name.
- **Funkcjonalności**: Autentyfikacja przez Devise (database_authenticatable, registerable, recoverable, rememberable, validatable).

### Interest (Zainteresowanie)
- **Pola**: id, name, description, timestamps.
- **Relacje**: has_many :user_interests, has_many :users (through :user_interests).
- **Walidacje**: presence i uniqueness dla name.

### UserInterest (Pośrednik dla relacji wiele-do-wielu)
- **Pola**: id, user_id, interest_id, timestamps.
- **Relacje**: belongs_to :user, belongs_to :interest.
- **Walidacje**: uniqueness dla pary user_id + interest_id.
- **Callback**: after_destroy :destroy_interest_if_empty – usuwa zainteresowanie, jeśli nie ma użytkowników.

### Comment (Komentarz)
- **Pola**: id, body, interest_id, user_id, moderation_status (enum: pending, approved, rejected), flagged (boolean), moderated_by (integer), timestamps.
- **Relacje**: belongs_to :interest, belongs_to :user.
- **Walidacje**: presence dla body.
- **Funkcjonalności**: Enum dla statusu moderacji (domyślnie 'approved'), metody flag!, approve!, reject!.

## Kontrolery

### ApplicationController
- **Funkcjonalności**: Konfiguracja permitted parameters dla Devise, aby zezwolić na pole name podczas rejestracji.

### InterestsController
- **Akcje**:
  - index: Wyświetla listę wszystkich zainteresowań.
  - show: Szczegóły zainteresowania, lista użytkowników.
  - new: Formularz tworzenia nowego zainteresowania (tylko dla zalogowanych).
  - create: Tworzy nowe zainteresowanie, automatycznie dodaje twórcę.
- **Funkcjonalności**: Uwierzytelnianie dla new/create.

### UsersController
- **Akcje**:
  - show: Profil użytkownika, lista jego zainteresowań i wszystkich dostępnych.
- **Funkcjonalności**: Ładowanie danych dla widoku.

### UserInterestsController
- **Akcje**:
  - create: Dodaje użytkownika do zainteresowania.
  - destroy: Usuwa użytkownika z zainteresowania.
- **Funkcjonalności**: Uwierzytelnianie, renderowanie partial dla Turbo Frames.

### CommentsController
- **Akcje**:
  - create: Tworzy nowy komentarz do zainteresowania.
  - flag: Zgłasza komentarz (ustawia flagged na true).
  - approve: Zatwierdza komentarz (dla moderatorów).
  - reject: Odrzuca komentarz (dla moderatorów).
  - submit_for_moderation: Wysyła komentarz do moderacji (zmienia status na 'pending').
  - destroy: Usuwa komentarz (tylko dla autora).
- **Funkcjonalności**: Uwierzytelnianie, filtrowanie komentarzy w zależności od statusu moderacji, autoryzacja właściciela dla destroy.

## Routes

- **Devise**: devise_for :users – ścieżki dla rejestracji, logowania itp.
- **Interests**: resources :interests, only: [:index, :show, :new, :create] do
  - resources :comments, only: [:create] do
    - member: post :flag, post :approve, post :reject, post :submit_for_moderation, delete :destroy
- **Users**: resources :users, only: [:show]
- **UserInterests**: Custom routes – post 'user_interests/:interest_id' (create), delete 'user_interests/:interest_id' (destroy)
- **Root**: root "interests#index"

## Widoki

### Layout (application.html.erb)
- **Elementy**: Navbar z linkami do rejestracji/logowania/profilu, container dla treści, alerty dla komunikatów.
- **Style**: Bootstrap, custom CSS z paletą barw i gradientami.

### Interests
- **index.html.erb**: Lista zainteresowań w kartach Bootstrap, link do tworzenia nowego (dla zalogowanych).
- **show.html.erb**: Szczegóły zainteresowania, lista użytkowników, przycisk dołączenia/usunięcia w Turbo Frame, formularz dodawania komentarzy, lista komentarzy z przyciskami "Zgłoś" (dla innych użytkowników) lub "Usuń komentarz" (dla autora), oraz przyciskami moderacji dla moderatorów.
- **new.html.erb**: Formularz tworzenia zainteresowania.

### Users
- **show.html.erb**: Profil użytkownika z dwoma sekcjami: własne zainteresowania i wszystkie dostępne, w Turbo Frames.

### UserInterests
- **_interest_list.html.erb**: Partial z listą zainteresowań użytkownika i dostępnych, z przyciskami.
- **_interest_button.html.erb**: Partial z przyciskiem dodania/usunięcia, dostosowany do Turbo Frames.

## Funkcjonalności Kluczowe

1. **Rejestracja i Logowanie**: Przez Devise, z dodatkowym polem name.
2. **Zarządzanie Zainteresowaniami**:
   - Tworzenie nowych (automatyczne dołączenie twórcy).
   - Dołączanie/usuwanie z istniejących.
   - Automatyczne usuwanie zainteresowań bez użytkowników.
3. **System Komentarzy i Moderacji**:
   - Dodawanie komentarzy do zainteresowań (domyślnie widoczne).
   - Zgłaszanie komentarzy przez użytkowników.
   - Moderacja przez moderatorów (zatwierdzanie/odrzucanie).
   - Opcjonalne wysyłanie komentarzy do moderacji przez autorów.
   - Filtrowanie komentarzy: wszyscy dla moderatorów, tylko zatwierdzone dla użytkowników.
4. **Dynamiczne Aktualizacje**: Turbo Frames dla płynnych zmian bez reloadu strony.
5. **Responsywny Design**: Bootstrap z custom stylami (gradienty, zaokrąglone krawędzie, paleta barw).

## Jak Uruchomić Aplikację

1. Zainstaluj zależności: `bundle install`
2. Przygotuj bazę: `rails db:migrate && rails db:seed`
3. Uruchom serwer: `rails server`
4. Otwórz http://localhost:3000

## Testy

- **Jednostkowe**: Dla modeli (User, Interest, UserInterest, Comment) i kontrolerów (InterestsController, UsersController, UserInterestsController, CommentsController).
- **Integracyjne**: Dla akcji kontrolerów, w tym zgłaszania komentarzy.
- **Systemowe**: Dla pełnych scenariuszy (rejestracja, logowanie, zarządzanie zainteresowaniami, komentarze) z Capybara i Cuprite.
- Uruchom: `rails test` lub `rails test:system`

## Zastosowania i Korzyści

Aplikacja demonstruje nowoczesne techniki Rails: autentyfikację, relacje wiele-do-wielu, dynamiczne interfejsy z Turbo, responsywny design. Może być rozszerzona o dodatkowe funkcje, jak komentarze, kategorie zainteresowań czy API dla mobilnych aplikacji.

Ten opis pozwala na pełne zrozumienie kodu, jego elementów i działania aplikacji.

## Jak Działa Moderacja Komentarzy

1. **Dodawanie Komentarzy**: Użytkownicy mogą dodawać komentarze do zainteresowań. Komentarze są domyślnie widoczne (status 'approved').
2. **Zgłaszanie**: Każdy użytkownik może zgłosić komentarz, ustawiając flagę 'flagged'.
3. **Moderacja**: Moderatorzy widzą wszystkie komentarze. Mogą zatwierdzić ('approved'), odrzucić ('rejected') lub zostawić w 'pending'.
4. **Wysyłanie do Moderacji**: Autor komentarza może opcjonalnie wysłać swój komentarz do moderacji, zmieniając status na 'pending'.
5. **Filtrowanie**: Zwykli użytkownicy widzą tylko 'approved' komentarze; moderatorzy wszystkie.

To zapewnia równowagę między wolnością wypowiedzi a kontrolą treści.

## Wyjaśnienia Kluczowych Terminów

### Devise
Devise to popularny gem (biblioteka) dla Ruby on Rails, który upraszcza implementację autentyfikacji użytkowników. Zapewnia gotowe moduły do rejestracji, logowania, resetowania hasła, potwierdzania konta itp. W aplikacji InterestHub, Devise obsługuje całą logikę uwierzytelniania, z dodatkowym polem 'name' dla imienia użytkownika.

## Jak Współpracują Elementy Projektu

Aplikacja InterestHub działa zgodnie z architekturą MVC (Model-View-Controller) Rails. Oto jak poszczególne elementy współpracują:

1. **Żądanie HTTP**: Użytkownik klika link lub wysyła formularz (np. dodanie komentarza).
2. **Routes**: Rails sprawdza `config/routes.rb`, aby dopasować URL do kontrolera i akcji (np. `POST /interests/:id/comments` -> `CommentsController#create`).
3. **Kontroler**: Akcja w kontrolerze (np. `CommentsController#create`) przetwarza żądanie, waliduje dane, wywołuje model i decyduje o odpowiedzi.
4. **Model**: Model (np. `Comment`) obsługuje logikę biznesową, walidacje, relacje i zapis do bazy (np. `comment.save`).
5. **Baza Danych**: Dane są zapisywane/wczytywane z SQLite3 poprzez ActiveRecord.
6. **Widok**: Kontroler renderuje widok (np. `interests/show.html.erb`), który generuje HTML z danymi z modelu.
7. **Turbo Frames**: Dla dynamicznych aktualizacji, kontroler renderuje partial (np. `_interest_button.html.erb`) w Turbo Frame, bez pełnego reloadu strony.
8. **Devise**: Dla autentyfikacji, kontrolery używają `before_action :authenticate_user!`, a widoki `current_user`.

### Kluczowe Części Kodu do Uwagi
- **Modele** (`app/models/`): Logika biznesowa, walidacje, relacje – kluczowe dla integralności danych.
- **Kontrolery** (`app/controllers/`): Obsługa żądań, uwierzytelnianie, renderowanie – centrum aplikacji.
- **Routes** (`config/routes.rb`): Definiuje dostępne ścieżki – zmiany tutaj wpływają na całą nawigację.
- **Widoki** (`app/views/`): Interfejs użytkownika – skupić się na `interests/show.html.erb` dla komentarzy i moderacji.
- **Migracje** (`db/migrate/`): Zmiany schematu bazy – ważne dla aktualizacji danych.
- **Testy** (`test/`): Zapewniają stabilność – szczególnie integracyjne dla pełnych scenariuszy.

Te elementy współpracują płynnie, umożliwiając skalowalną i bezpieczną aplikację.

# STAY/ · Flutter hotel booking

A guest app for exploring rooms, reviewing a stay and checking in. The booking model keeps the room price, discounts, fees and final amount together as a reservation moves through its lifecycle.

[Try STAY/](https://hotelbooking-95a05.web.app/) · [Open the original prototype](https://callmeheinhtet.github.io/flutter-hotel-booking/) · [About the developer](https://heinhtetsoe.cc/)

| STAY/ showcase | Original Flutter prototype |
| :---: | :---: |
| [<img src="screenshots/stay.png" height="350" alt="STAY/ sign-up screen with email and password fields on cream paper">](https://hotelbooking-95a05.web.app/) | [<img src="screenshots/prototype.png" height="350" alt="Original Create Account screen with a dark background and lime accents">](https://callmeheinhtet.github.io/flutter-hotel-booking/) |

This repository contains the **original dark prototype**. The light STAY/ redesign shown in my portfolio runs separately on Firebase Hosting. The screenshots compare the sign-up forms. Open either demo on a phone or use a narrow browser window to see the mobile layout.

**Demo only.** [Payment processing](lib/services/payment_service.dart) simulates a transaction. Use fictional details and never enter real card data.

## Follow a booking through the code

| Question | Where to look |
| --- | --- |
| What happens when a guest chooses a room? | [Room details](lib/screens/room_details_screen.dart) and [check-in](lib/screens/checkin_screen.dart) hold the guest-facing steps. |
| How are older records handled? | [Booking](lib/models/booking.dart) reads legacy map fields and Firestore timestamps. Status parsing accepts both `cancelled` and `canceled`. |
| How do screens stay current? | [BookingService](lib/services/booking_service.dart) reads and writes Firestore records. [BookingProvider](lib/providers/booking_provider.dart) listens for changes and groups stays by status for the UI. |
| Where does the bill appear? | [Invoice details](lib/screens/invoice_details_screen.dart) presents the guest’s charges. |

## Run the model tests

The CI job uses Flutter 3.32.8. Use the repository root containing [pubspec.yaml](pubspec.yaml). The tests use fictional bookings in memory and require no Firebase project.

```sh
git clone https://github.com/callmeHeinHtet/flutter-hotel-booking.git
cd flutter-hotel-booking
flutter pub get
flutter test
```

[Booking tests](test/booking_test.dart) cover a stay crossing a month boundary, legacy cancellation labels and invoice values after check-in.

## Run the web app locally

1. Set up a development Firebase project with email/password authentication and Cloud Firestore.
2. Install the Firebase and FlutterFire CLIs and run `flutterfire configure` from the project root. Select your own development project and Web to generate local settings.
3. Configure access for your development users. The checked-in [Firestore rules](firestore.rules) contain an expired test window. Review them before using a new database.
4. Run `flutter run -d chrome`. Create a fictional guest in your own project, browse a room and check the booking history.

The [app entry point](lib/main.dart) initializes Firebase and wires up Provider. The [docs](docs/) directory contains the compiled GitHub Pages build. Keep the [base URL](docs/index.html) relative (`./`) when publishing to a project subdirectory so the same build can load at either path.

## Design notes

The original app pairs lime actions (`#B2D732`) with charcoal surfaces (`#0A0A0A`, `#1A1A1A` and `#2A2A2A`). It includes membership cards, offers and [guest services](lib/screens/services_screen.dart). STAY/ explores the same sign-up flow with a shorter form, larger type and a light background.

[MIT license](LICENSE)

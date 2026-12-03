# Flutter build notes

1. Install Flutter SDK and Android Studio / Xcode.
2. Run `flutter create .` inside this folder if platform folders are not present.
3. Run `flutter pub get`.
4. Android test: `flutter run`.
5. Android release: configure signing and run `flutter build appbundle`.
6. iOS release: on a Mac with Xcode, configure signing and run `flutter build ipa`.

The current Flutter screen is a UI starter only. Connect authentication, seller/customer roles, catalog, orders, and secure backend calls before production.

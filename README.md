# Flutter Study

An interactive way through *Flutter Complete Reference 2.0*: the concepts of
the book in short lessons, brought up to date, with runnable code, exercises
and questions. The mistakes come back in the review.

## Studying

```sh
mise trust && mise install   # the Flutter pinned in mise.toml
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter build web --release
python3 -m http.server 4200 --bind 127.0.0.1 --directory build/web
```

Then open http://127.0.0.1:4200. The progress lives in the browser, tied to
that address: keep the port.

## On Android

```sh
flutter build apk --release
# build/app/outputs/flutter-apk/app-release.apk
flutter install   # on the phone plugged in, or copy the file to it
```

The phone keeps a progress of its own. The APK is signed with the debug key of
the machine that builds it: one built elsewhere does not install over it, and
uninstalling loses the progress. The lessons come from a book that was bought:
keep the file to yourself.

## Developing

```sh
flutter run -d chrome --web-port 4200
dart run build_runner watch --delete-conflicting-outputs
flutter test
dart run tool/check_content.dart      # every lesson: structure and code
dart run tool/check_content.dart 7 12 # only these chapters
```

## The playground

[DartPad](https://github.com/dart-lang/dart-pad/blob/main/doc/embedding-guide.md)
in an iframe: it analyzes, compiles and runs the code inside the browser, and
sends it to no server. The iframe is sandboxed and of another origin, so the
code cannot reach this page nor its data. On Android the same iframe runs in a
webview, with no channel to the app. It needs the network to load, and
resolves only the SDK, `material_ui` and `cupertino_ui`: code that needs
anything else is shown without the "Prova" button.

DartPad's cookie banner covers the bottom of the examples, buttons included,
until you answer it.

## The lessons

All the texts are in `lib/l10n/`:

- `app_it.arb`: the words of the interface, the same for any book;
- `it/book.json`: title, introduction, and the parts with their chapters;
- `it/chapter_NN.json`: the lessons, one file per chapter.

[docs/content_guide.md](docs/content_guide.md) says how to write them. When
Flutter moves on, update `mise.toml` and run `tool/check_content.dart`: what
no longer compiles, or is deprecated, fails.

## Another book

Nothing in `lib/**/*.dart` changes. In a copy of this repository:

1. Replace the files of `lib/l10n/it/` with those of the book.
2. Write its index in `test/fixtures/data/book_index.json`: the tests hold the
   lessons to it.
3. Give the app its name in `web/index.html`, `web/manifest.json` and
   `android/app/src/main/AndroidManifest.xml`, and an `applicationId` of its
   own in `android/app/build.gradle.kts`, to install it beside this one.
4. Serve it on another port: the progress is tied to the address.

In another language, say English, also translate `app_it.arb` into
`app_en.arb`, rename `it/` to `en/`, and name them in `l10n.yaml` and
`pubspec.yaml`. `test/pages/` looks for the Italian words of the interface.

The playground runs Dart and Flutter only. Code in other languages is shown
without the "Prova" button and is not checked, and the code of a question is
always Dart.

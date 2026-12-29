# Writing the lessons

The lessons live in `lib/l10n/it/chapter_NN.json`, one file per chapter of
*Flutter Complete Reference 2.0* (01-23, the appendix is 24). They teach the
same concepts as the book, brought up to date: the book stops at Flutter 3.10
and Dart 3.0, the app teaches the Flutter pinned in `mise.toml`.

`lib/l10n/it/book.json` has the title, the introduction and the parts, each
with the numbers of its chapters: a new chapter is a file and its number there.

Code and texts stay together on purpose: the names, the comments and the
output of the examples are in the language of the lesson too.

One command checks a chapter, structure and code. It is the definition of done:

```sh
dart run tool/check_content.dart 2
```

## Shape

`lib/models/` is the schema, and an unknown key is an error.

```json
{
  "number": 2,
  "title": "Variabili e tipi",
  "summary": "Una o due frasi: cosa copre il capitolo e perché serve.",
  "lessons": [
    {
      "id": "02-01",
      "title": "var, final e const",
      "goal": "Scegliere tra var, final e const senza pensarci.",
      "bookSections": ["2.1", "2.1.1"],
      "bookPages": "33-36",
      "steps": [
        {
          "title": "Il titolo dice l'idea",
          "blocks": [
            { "type": "text", "text": "Un'idea.\n\n- un punto\n- un altro" },
            { "type": "code", "title": "Titolo breve", "runtime": "dart",
              "code": "void main() {\n  final x = 1;\n  print(x);\n}\n",
              "focus": "  final x = 1;" },
            { "type": "note", "text": "Un errore tipico, o cosa provare." },
            { "type": "table", "headers": ["", "final", "const"],
              "rows": [["Valore noto", "a runtime", "in compilazione"]] },
            { "type": "details", "title": "Perché?", "text": "Il resto." }
          ],
          "question": {
            "question": "Che cosa stampa?",
            "code": "void main() {\n  print(1 + 2);\n}\n",
            "options": ["`12`", "`3`", "Non compila"], "answer": 1,
            "explanation": "Perché è giusta, e perché le altre no."
          }
        }
      ],
      "takeaways": ["Da due a quattro frasi: la lezione in dieci secondi."],
      "updates": [
        { "kind": "added", "since": "Dart 3.10",
          "text": "Cosa dice il libro, e cosa vale oggi.",
          "url": "https://dart.dev/..." }
      ],
      "exercise": { "prompt": "…", "runtime": "dart",
        "starter": "…", "solution": "…" }
    }
  ]
}
```

- `label`, in a chapter, takes the place of "Capitolo 24": `"Appendice"`.
- `bookSections`: the keys of `test/fixtures/data/book_index.json`. Every entry
  of the chapter belongs to a lesson; group the ones that teach one concept.
- Texts accept `` `code` `` and `**bold**`, nothing else of Markdown: no
  headings, no links. Paragraphs are split by an empty line, list items start
  with `- `. Lists and paragraphs only in `text` and `details` blocks.
- `updates.kind`: `added`, `changed`, `deprecated`, `removed`.

## Teaching

The app opens a lesson one step at a time, and the next only once the question
of the step is answered. So a lesson is a dialogue, not a page: say one thing,
have the reader use it, go on. Lesson `10-04` is the model.

- In Italian, informal "tu"; technical terms stay in English when developers
  say them in English (widget, stream, callback). The reader programs already.
- **3 to 8 steps, one idea each.** A step fits a screen: at most 65 words of
  `text` and `note`, one code or one table. The title says the idea ("Dopo un
  await, controlla mounted"), not the topic ("mounted").
- **Plain words, whole sentences.** The voice is the one of the book: calm,
  neutral, "noi" on the example and "tu" for the advice. Say how two facts are
  linked ("quindi", "perché", "se") instead of lining up fragments. No slogans,
  no personified compiler, no closing line that repeats the point. The
  `humanizer` skill lists what to avoid.
- First what goes wrong or what you want to do, then the rule, then its name. A
  concrete example beats a definition; a term nobody has met yet is explained
  where it appears.
- **Nothing is lost.** What is true but can wait (exceptions, internals, the
  other way to do it) goes in a `details` block, closed until the reader opens
  it: 110 words at most, titled with the question it answers. What the
  questions or the exercise need is never hidden there.
- **A question for nearly every step**: never two steps in a row without one,
  and always one on the last. It makes the reader use the idea just read, not
  repeat it: predict the output, fill the gap, find the bug, choose for a
  concrete case. One right answer, its position varied; the wrong ones are
  mistakes people really make. The explanation says why in two sentences.
- **Own words, own examples.** Never translate or copy the book's sentences or
  its listings. `bookPages` sends the reader to the original.
- An exercise in at least half of the lessons where writing code helps. Its
  prompt says in a few lines what to write and how to know it works.

### The code of a question

At most 14 lines. The checker runs or compiles it, and reads the answer in the
right option:

- **What does it print?** Complete code with a `main`, and the right option is
  the output, all in backticks, its lines split by ` / `: `` `1 / 2` ``.
- **Fill the gap.** The code has one `___`; every option is code in backticks,
  and with the right one it compiles.
- **Does it compile?** The right option starts with `Non compila`, and it must
  not.
- Anything else only has to compile.

Without imports of its own, the code of the last three gets all it needs
(`dart:` libraries, `material_ui`): show only the lines that matter.

## Up to date

- `steps` and `takeaways` teach **today's** way only. What the book
  says differently goes in `updates`, with the version and an official source
  (dart.dev, docs.flutter.dev, api.flutter.dev, api.dart.dev, pub.dev, the
  flutter/dart-lang repositories). Never write an update from memory: open the
  page and check that it says so. No update to report is a fine outcome.
- Material and Cupertino come from `package:material_ui/material_ui.dart` and
  `package:cupertino_ui/cupertino_ui.dart`; the libraries inside the SDK are
  deprecated.

## Code

- `focus`: the lines to look at, copied from `code`, whole and in a row, 16 at
  most. The app shows only those, and the rest on request; "Prova" runs it all.
  Code longer than 16 lines needs it. Best is code that is short on its own.
- A Dart block is a whole library that compiles alone, imports included, and
  passes the analyzer with no deprecated API. To show wrong code, comment it
  out with the error it gives. Lines within 70 characters.
- `"runtime": "dart"`: runs in the playground console, has a `main`, prints
  something worth seeing. `"runtime": "flutter"`: has a `main` that calls
  `runApp`. Both import only `dart:` libraries that work in a browser (no
  `io`, `ffi`, `isolate`, `mirrors`), `package:flutter/…`, `material_ui` and
  `cupertino_ui`: DartPad resolves nothing else. No network, no assets.
  Remember that on the web an `int` is a double: no 64-bit tricks.
  What a `flutter` example prints ends in a console under the code, in the
  "Code" tab of the playground: say so, or better show it on the screen.
- `"runtime": "none"`: still compiled, never run. The packages available are in
  `tool/snippets/pubspec.yaml`.
- Other languages set `"language"` (`yaml`, `shell`, `kotlin`, `swift`, `json`,
  `html`, `cpp`…) and are not checked. `dart-fragment` is for the rare Dart
  that cannot compile here, e.g. because it needs code generation.
- A `dart` exercise checks itself: `main` calls the code to write, throws a
  `StateError` with a helpful message when it is wrong, prints `✅` when right.
  The starter compiles (`throw UnimplementedError()` where the reader writes)
  and fails; the solution passes. A `flutter` starter compiles, and the prompt
  says what must be seen on screen.

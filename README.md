# Frenched

A complete beginner French course (CEFR A1, moving into A2) as a Swift Playgrounds app for iPad, iPhone and Mac.

## Open it

- **iPad:** download the repository, unzip it in Files, and tap `Frenched.swiftpm` to open it in Swift Playgrounds. Press Run.
- **Mac:** double-click `Frenched.swiftpm` to open it in Swift Playgrounds or Xcode 15 or later, and run it on an iPhone or iPad simulator.

It needs iOS or iPadOS 17. It works offline, has no accounts, and keeps progress on the device.

## What is inside

| Tab | Contents |
| --- | --- |
| Learn | 24 units in 4 stages. Each has a grammar lesson with quick checks, a word list with flashcards, a dialogue or text with questions, exercises, and a spelling test |
| Practice | Spaced-repetition flashcards, spelling bee, dictation, verb workout, sentence builder, *Le or la?* swipe game, numbers, matching, and a review of your own mistakes |
| Read | 5 longer stories and all unit texts, with audio and tap-to-translate |
| Reference | Searchable grammar and words, 51 verbs in five tenses, alphabet and sounds |
| Progress | Points, streak, daily goal and unit progress |

## How spelling is marked

In grammar exercises, a missing accent is pointed out but still accepted. In spelling, dictation and number exercises, and where the accent changes the meaning (*ou / où*), it counts as a mistake. The letters you missed are underlined.

## Change or add content

Lessons are plain Swift in `Frenched.swiftpm/Content`. Type normal apostrophes and spaces: the app applies French typography. In `choose(...)`, write the right answer first.

After editing, run `Tests/run.sh`. It needs a Swift compiler and checks the content, verb forms, numbers and answer marking.

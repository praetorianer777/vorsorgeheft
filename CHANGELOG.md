# Changelog

All notable changes to this project are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the versioning [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.9.1] - 2026-11-28

### Bug fixes

- give a phone copied by device transfer its own sync identity (0ec5e32)
- offer today when recording an appointment as done (58331fc)
- pair both phones from a single scan (9be7e81)
- try every address of the other phone, Wi-Fi first (d04ae70)
- wait for the pairing code to carry the new device name (12ac5da)
- refuse a release whose upgrade fixture is missing (5ba747b)

### Other

- cover upgrades from v0.9.1 and its install marker (02f69c1)
- pin Flutter to 3.47.9 instead of the latest stable (5e4fc9b)
- record the catalog source texts as of 2026-11-14 (7161731)
- record the catalog source texts as of 2026-11-07 (7eb3f9b)
- record the catalog source texts as of 2026-10-16 (690e40c)
- record the catalog source texts as of 2026-10-15 (ab5b5ac)
- say where the line between catalog data and code runs (73ebcf2)
- cover "remind me later" where the decision is made (d1d2e53)
- start the iOS run over when it hangs before a test (ff5c4a7)

## [0.9.0] - 2026-09-29

### Features

- put the flu and COVID-19 shots on the season, not the birthday (3870bc3)

### Bug fixes

- show one instance of a yearly entitlement, not two (e2d62ff)
- give six- to eleven-year-olds the prophylaxis they are owed (504ca91)

## [0.8.0] - 2026-09-28

### Features

- grant the second screening colonoscopy (0e92901)
- add the maternity catalog (8f5dd98)
- pass changes on to a third phone (8050de2)
- record or put off an appointment from the reminder (e208a7a)

### Bug fixes

- stop listing a yearly entitlement three times (505c63c)
- grant the notification permission in one command (9ff7b8f)
- make the specs survive a real device (f0ff348)
- build any tag from a dispatch of the release workflow (a088a4b)
- keep a quoted CI-skip marker out of the release commit (0ab3730)

### Other

- add the upgrade fixture for v0.8.0 (3308785)
- record the catalog source texts as of 2026-09-28 (7e092db)
- close the gaps a coverage run turned up (28a8efc)
- hold the children's catalog to the guideline table (a1e8d6c)
- hold the engine, the clock change and large type (f5f7384)
- say what the screen answered when a code is scanned (38fc275)
- let the keyboard go before a dialog closes (0eaf3b7)
- cover the mDNS answers the app writes by hand (ac2cc8c)
- walk the screens nothing walked (9d1168c)
- untrack the generated Linux build files (a34fa08)
- focus a field before typing, and wait for pairing (278becc)
- let each step of the form check that it landed (c356799)
- retry a save, and keep the simulator keyboard still (41676d1)
- get the last message out of the way before tapping (1181827)
- wait for the screen behind a saved form (d77ba13)
- scroll only when the target is off screen (25cbb8f)
- give the device suites room and a live report (0ebe568)

## [0.7.0] - 2026-09-25

### Features

- generate the Play Store listing graphics (a7c52a8)

### Bug fixes

- keep the database out of cloud backups (b5336a4)

### Other

- bring the README up to date with what ships (e1d1f2a)
- cover a peer that does not speak the protocol (c0b78db)
- confirm the dental rules against the reissued IP-RL (a5dd118)
- record the catalog source texts as of 2026-09-23 [skip ci] (404d3eb)

## [0.6.1] - 2026-09-22

### Bug fixes

- allow recording an appointment on any date since birth (431aa74)
- show what has lapsed above what is decades away (2f0ee07)
- let the U1 and the newborn screening lapse instead of staying due (6451487)

### Other

- add the v0.6.1 upgrade fixture ahead of its tag (a68efeb)
- add the v0.6.0 upgrade fixture and let fixtures precede tags (1e97788)

## [0.6.0] - 2026-09-22

### Features

- take dogs and cats into the family (feff2ac)

### Other

- check out the full history so the release tags are present (cf9d696)
- upgrade a database from every released version to the current one (8a7d5da)

## [0.5.1] - 2026-09-22

### Other

- walk both sexes through every age from birth to twenty (f052334)

## [0.5.0] - 2026-09-22

### Features

- let a person have their own recurring appointments (4be39fd)

### Bug fixes

- keep the detail page on an appointment it just recorded (404d9c2)

## [0.4.0] - 2026-09-21

### Features

- set apart what starts more than five years ahead (a15ddda)
- name the dose in the title of a vaccination series (253b2d4)
- rename the app to Vorsorgeheft (175ca9a)
- show the family on the app icon (a14b343)
- complete the date separators while a date is typed (1f4dded)

### Other

- publish a privacy policy page for the store listing (464921c)
- build the Play Store app bundle in the release workflow (5778d08)

## [0.3.0] - 2026-09-21

### Features

- Optional vaccinations: the flu and COVID-19 vaccinations before the
  standard age, TBE for risk areas with its boosters, whooping cough in
  pregnancy, and the HPV and meningococcal B catch-ups can be switched on
  per person in the edit form, each with the STIKO's reason and its source.
  Off by default; switched on, they appear on the timeline and in the
  reminders, and the choice reaches the other phone.

### Bug fixes

- A person can be deleted again, from the edit form, after a confirmation.
  Their recorded appointments and reminders go with them, and the deletion
  reaches the other phone with the next sync.

### Other

- The nightly catalog watch now keeps the text of every source document and
  files the diff when one changes, so the person maintaining a catalog reads
  the changed paragraphs instead of the whole guideline. Fingerprints are
  gone; the text is the memory.

- Tests now pin down what the suite left open: catalog invariants over every
  shipped catalog, the horizon and booster edge cases of the schedule engine,
  what a third phone does and does not receive, undo against a re-record, a
  peer removed and paired again, the reminder window topping up, a renamed
  person's calendar export, and end-to-end passes in German, through the
  edit form, over a school-age child's timeline, and against a file that is
  not a bundle.
- Catalog rules can no longer be renamed or removed by accident: a ledger of
  every id that ever shipped is enforced by a test, a rule a guideline drops
  is retired with `retiredOn` and keeps its recorded appointments readable,
  and after an update the family screen says once which catalog changed and
  what the new edition brought.

## [0.2.1] - 2026-09-21

### Bug fixes

- The version shown in settings follows a release again: v0.2.0 still said
  0.1.0 because the release script did not rewrite that constant.

## [0.2.0] - 2026-09-21

### Features

- Reminders can be switched off, moved to another time of day, and set to
  fire 30, 14, 7, 3 or 1 days before a window opens and before an
  entitlement lapses, in settings. The choice stays on the phone it was made
  on; the "How this app works" screen states the chosen values.

### Features
- "Send to the other phone" seals the family under a six-digit code, shows
  the code and hands the file to the share sheet; "Receive from the other
  phone" opens it with that code. The `.vorsorge` file type is registered
  on Android and iOS so a received file opens the app. The password export
  stays for backups that are kept.
- The family can be given a name. It heads the start screen instead of
  "Family", reaches the other parent's phone with the next sync, and names the
  family's calendar export and the encrypted file.
- A "Report a problem" tile in settings opens a GitHub issue prefilled with
  app version, OS and language. Nothing leaves the phone until the person
  sends it.
- A phone that was never given a name introduces itself to the other one by
  its model, such as "Pixel 8" or "iPhone 15", instead of both showing up as
  "My phone". The pairing dialog says that the name is what the other phone
  will see.
- An icon of its own, a calendar leaf with a check mark in the app's green,
  on Android (adaptive) and iOS, in place of the Flutter default.
- A "How this app works" screen in settings explains, in plain words, where
  the appointments come from with the source documents linked, how the dates
  are worked out from the date of birth, what each status symbol means, when
  reminders fire, where the data lives and what happens when a guideline
  changes.
- When both phones recorded the same appointment, the later entry wins as
  before, but the phone whose entry was replaced now says so on its family
  screen until dismissed, naming the appointment, both dates and the device.
  The sync screen states the rule up front and suggests a hotspot when there
  is no shared Wi-Fi.

### Bug fixes
- The stored language is restored on start by a read nobody waits for; when
  it landed after the app's state was already torn down it threw into
  whatever ran next. It is now dropped instead.
- The dental examinations Z1 to Z6 lapse with their age span, as the U
  check-ups do: a child added later finds the ones that are over under "No
  longer available" instead of an "Overdue" that never clears.

### Other
- Every schema version ever shipped is recorded, and a test migrates each
  one to the current schema and checks the result against a fresh install;
  another fills a database the way v0.1.0 did and finds everything intact
  after the upgrade. The test gate refuses a changed table without a new
  schema dump, so a forgotten migration cannot ship.
- A bundle written in 2026 lives in the repo and every later version has to
  open it, so a family recorded today reaches the phone of ten years on. The
  end-to-end specs also run nightly on an iOS simulator.
- A device-only test schedules a reminder through the real notification
  plugin and reads it back from the shade, so the nightly emulator run proves
  a reminder is actually posted, not just planned.

## [0.1.0] - 2026-09-21

### Features

- A newborn added after the first days is offered to record the clinic
  examinations in one go, and the timeline says what to do next - how long is
  left, how long until a window opens - instead of when an entitlement opened.
  Overdue leads the list; each entry carries a status glyph.
- A one-time support prompt after the third recorded appointment, dismissible
  for good, plus a permanent link to the sponsor page in settings.
- Reminders before an appointment's window opens, and escalating warnings
  before an entitlement lapses. In German and English, at nine in the morning
  local time.
- Every change is recorded so two phones can be brought to the same state
  later without a server or an account. Edits made on both devices while apart
  are merged field by field, so renaming a child on one phone and recording an
  appointment on the other no longer costs one of the two.
- Keep a profile per family member and see their appointments on one timeline,
  grouped into what needs doing now, what is coming up, what is settled and
  what can no longer be had. Each appointment names the guideline it comes from
  and the date that guideline was last reviewed.
- Record an appointment as done or deliberately skipped, and undo it.
- German and English throughout, following the system language unless a
  language is picked in the new settings screen; that choice stays on the
  device it was made on. Dates and distances in time read in the chosen
  language, so a window opens "in 3 Wochen" or "in 3 weeks". The German
  designations U6, J1, Td and the rest are kept in the English text and
  explained where they are shown.
- Children's check-ups U1 to U9 and the J1, with the exclusion deadlines past
  which the entitlement lapses, plus the newborn, hearing, pulse-oximetry and
  cystic-fibrosis screenings. U10, U11 and J2 are included but flagged as
  depending on your insurer.
- Work out what is due for a person from their date of birth, covering one-off
  age windows with exclusion deadlines, recurring entitlements, one-off
  entitlements from an age, vaccination series whose doses depend on when the
  previous one was given, and boosters

### Other

- Set up the project scaffold, the test entry point and CI
- Cut releases with `./release.sh`: the version is derived from the commits
  since the last tag, written to `pubspec.yaml` and the Android config at once,
  and the tag carries the notes CI publishes. The APKs are signed with the
  keystore from the repository secrets, or debug-signed and marked a prerelease
  while those secrets are missing.

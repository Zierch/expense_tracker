# Changelog

All notable changes to Expense Tracker are documented in this file.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

Releases before v1.4.2 predate this changelog; their notes remain on GitHub Releases.

## [Unreleased]

## [1.11.2] - 2026-12-29 — hide all amounts, and a Settings page that cannot get stuck

The eye on the dashboard's balance card now hides **balance, income and expense**
together, on Android and on the web desktop layout. Before, only the balance
figure was masked while income and expense stayed readable beside it.

**Settings and Google sign-in.** Cancelling Google's account picker no longer
paints an error card over the Settings page, and a failure on the account stream
can no longer replace the whole page with a single notice. The settings — theme,
reports, app updates — stay on screen; any Google problem is shown inside the
Google Drive card with a *Try again* button, and pulling down refreshes the
account state. Cancelling the picker is treated as a neutral action.

**Other fixes.** Failed reads on Home and Statistics now say what happened and
offer a retry instead of printing the raw error. The web desktop transaction
table has a delete action. The desktop cards no longer flash `Rp 0` before data
arrives. An edit page for a transaction that no longer exists shows a message and
a way back instead of an empty form. The web login form has a password
visibility toggle and submits on Enter. Actions refused by the read-only demo
account now explain that clearly. In Statistics, stepping forward stops at the
current week or year.

**Android behaviour.** Offline Drift storage, Google Drive backup and restore,
PDF and CSV exports, and local categories and transactions are unchanged from
v1.11.1. No database migration is required.

**Upgrading.** Download the APK attached to this release, or check for updates
in Settings. Your categories, transactions and Google Drive sign-in are kept.

**Google Drive access.** The OAuth consent screen is in testing; only approved
test accounts can use Drive backup. The app requests the `drive.file` scope and
uploads only when you start a backup.

**Privacy.** On Android, the app stores your data locally and has no analytics,
ads, or application server. The update check contacts GitHub's public release
API, and Android Auto Backup and device-to-device transfer are disabled.

## [1.11.1] - 2026-12-19 — shared month selection across Home and Statistics

Home and Statistics now share the selected month. Picking a month on the
dashboard keeps that same month active when you switch to the Statistics tab,
and changing the month (or stepping by week or year) on Statistics carries back
to Home.

**Android behaviour.** Offline Drift storage, Google Drive backup and restore,
PDF and CSV exports, and local categories and transactions are unchanged from
v1.11.0. No database migration is required.

**Upgrading.** Download the APK attached to this release, or check for updates
in Settings. Your categories, transactions and Google Drive sign-in are kept.

**Google Drive access.** The OAuth consent screen is in testing; only approved
test accounts can use Drive backup. The app requests the `drive.file` scope and
uploads only when you start a backup.

**Privacy.** On Android, the app stores your data locally and has no analytics,
ads, or application server. The update check contacts GitHub's public release
API, and Android Auto Backup and device-to-device transfer are disabled.

## [1.11.0] - 2026-11-10 — readable colours, and Allowance is back

Three pairs of colours in the app were below the contrast everything else holds
itself to, and all three were found by measuring rather than by looking.

The pie chart's legend drew each category's icon in that category's colour on a
14% tint of the same colour — 1.74:1 for Allowance, 1.91:1 for Food. The icon was
the one thing in the row you could not see. It is now a darker shade of the same
hue, which clears 5:1 for every category and still reads as a colour key.

The amount figures in light mode were 3.41:1 (income) and 4.38:1 (expense) on a
white row, under WCAG AA for the size of text they colour. They are darker now,
with the hue unchanged: green still means money in, red money out. The same
correction reaches the PDF report, where the figures were 3.15:1 on their panel.

Fuel, Allowance and Coffee Shop had no icon of their own on one screen or the
other, so a row could be a generic box while the pie chart knew its colour.

**Allowance is back.** v1.10.0 renamed it to Pocket Money and v1.10.1 stopped
offering it for new transactions; both are undone. It is a normal income
subcategory again, under the name it had before. The upgrade renames the existing
row in place, so a transaction you already recorded under Pocket Money keeps
pointing at the same subcategory and only the label changes — nothing is
duplicated and nothing is lost.

**Restoring an older backup.** A snapshot taken while Pocket Money existed names
it in the file. Restoring one, by file or by Drive sync, now puts those
transactions under Allowance rather than creating a second subcategory beside it.
If you had made a Pocket Money of your own, that one is left alone.

**Two smaller things.** The Review button on the update notice now opens Settings
with the Settings tab highlighted, instead of showing the page while the bar still
said Home. And the old summary card, which the redesign had left unreferenced, is
gone.

**Upgrading.** Your data is untouched; the app upgrades its database on first
launch, which takes no noticeable time. Your categories, transactions and Google
Drive sign-in are kept.

**Installing.** Download the APK attached to this release, or check for updates
in Settings. An older debug-signed build must be uninstalled before installing
the release-signed APK; uninstalling deletes local data.

**Google Drive access.** The OAuth consent screen is in testing; only approved
test accounts can use Drive backup. The app requests the `drive.file` scope and
uploads only when you start a backup.

**Privacy.** The app has no analytics, ads, or application server. The update
check contacts GitHub's public release API. Android Auto Backup and
device-to-device transfer are disabled, so keep a separate backup of your data.

## [1.10.3] - 2026-11-07 — a pie chart with colours

The expense breakdown on Statistics drew every slice in the same grey. The
colours are chosen by category name, and that list still held the names from
before the redesign: the categories the app ships with now — Coffee Shop, Fuel,
Pocket Money — were not in it, so they all fell through to the one default.
Each has its own colour again, and Coffee Shop shares Food's amber because it is
the same kind of spending.

Nothing else changes. Your data, your categories and the database are untouched,
so there is no upgrade step and no waiting on first launch.

**Installing.** Download the APK attached to this release, or check for updates
in Settings. An older debug-signed build must be uninstalled before installing
the release-signed APK; uninstalling deletes local data.

**Google Drive access.** The OAuth consent screen is in testing; only approved
test accounts can use Drive backup. The app requests the `drive.file` scope and
uploads only when you start a backup.

**Privacy.** The app has no analytics, ads, or application server. The update
check contacts GitHub's public release API. Android Auto Backup and
device-to-device transfer are disabled, so keep a separate backup of your data.

## [1.10.2] - 2026-11-06 — the dashboard card you could not see, and the gap under the list

In light mode the "Every little entry counts" card was almost the same colour as
the page behind it. Its fill sat at 1.04:1 against the background and its border
at 1.14:1, so neither the card nor its edge read as anything at all — the mascot
and the Add button looked like they were floating loose under the balance. The
card keeps its pale green, a shade deeper now, with an edge that says where it
ends. Dark mode was never affected and looks exactly as it did.

The dashboard also left 88px of empty space between the last transaction and the
tab bar. That space was reserved for a floating add button, which the bottom
navigation replaced in v1.10.0; nothing was removed with the button, so scrolled
all the way down the list ended well short of the bottom. It now ends where the
list ends.

Nothing else changes. The database is untouched, so there is no upgrade step and
no waiting on first launch.

**Installing.** Download the APK attached to this release, or check for updates
in Settings. An older debug-signed build must be uninstalled before installing
the release-signed APK; uninstalling deletes local data.

**Google Drive access.** The OAuth consent screen is in testing; only approved
test accounts can use Drive backup. The app requests the `drive.file` scope and
uploads only when you start a backup.

**Privacy.** The app has no analytics, ads, or application server. The update
check contacts GitHub's public release API. Android Auto Backup and
device-to-device transfer are disabled, so keep a separate backup of your data.

## [1.10.1] - 2026-11-06 — statistics and settings refinements

Statistics now shows period comparisons, labelled charts and a category donut with a legend. The launch screen includes the app name and tagline, and Settings can show the last-used Google account while signed out. Sign-in still requires an explicit action.

Allowance is no longer offered for new income transactions. Existing transactions using it are retained. When editing a transaction, its expense or income type cannot be changed.

**Installing.** Download the APK attached to this release or check for updates in Settings. An older debug-signed build must be uninstalled before installing the release-signed APK; uninstalling deletes local data.

**Google Drive access.** The OAuth consent screen is in testing; only approved test accounts can use Drive backup. The app requests the `drive.file` scope and uploads only when you start a backup.

## [1.10.0] - 2026-11-06 — a refreshed tracker and full backups

Home, Statistics, and Settings have a new design with light and dark themes. The dashboard shows your balance and recent activity; Statistics offers week, month, and year views and PDF and CSV reports.

Google Drive backup now saves all transactions as one snapshot. Up to three verified snapshot versions are retained. Sync merges transactions without overwriting existing local data. Monthly backup files from older versions are not imported automatically or deleted. Sign in explicitly from Settings before using Drive.

New default subcategories include Coffee Shop and Fuel for expenses and Pocket Money for income. Existing transactions are retained during the database upgrade.

**Installing.** Download the APK attached to this release, or check for updates in Settings. An older debug-signed build must be uninstalled before installing the release-signed APK; uninstalling deletes local data.

**Google Drive access.** The OAuth consent screen is in testing; only approved test accounts can use Drive backup. The app requests the `drive.file` scope and uploads only when you start a backup.

**Privacy.** The app has no analytics, ads, or application server. The update check contacts GitHub's public release API. Android Auto Backup and device-to-device transfer are disabled, so keep a separate backup of your data.

## [1.9.2] - 2026-11-02 — the balance carries, and a week is a whole week

The balance on the dashboard used to be the month's own income minus the month's
own expense, so it read zero on the 1st of every month and whatever was left from
before simply vanished from the card until you spent it. It now carries: the
figure is everything entered up to the end of the month you are looking at, so
the first day of a month starts on the last day of the previous one. Income and
expense above it still describe that month alone — only the balance is a running
total.

**Weeks are no longer cut at the month edge.** The weekly section of the
statistics page groups by Monday-to-Sunday weeks now, and a week keeps the days
it reaches into the month next door. A spend on the 30th of September belongs to
the first week of October, and the closing week runs to its own Sunday instead of
stopping on the 31st. The week that straddles a month boundary appears under both
months, because it is the same seven days; the month's own total and the daily
detail still count the month and nothing else, so the weekly rows can add up to
slightly more than the total above them.

**Choosing a month takes one tap.** The statistics page used to open a calendar
of days for a page that only filters by month. Tapping the month's name at the
top now offers the months themselves, the same picker the dashboard uses.

Nothing else changes. The database is untouched, so there is no upgrade step and
no waiting on first launch.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.9.1] - 2026-10-28 — the edit form keeps your subcategory

Editing a transaction used to open with its subcategory already gone. The form
read the row and its categories at the same time, and the categories arriving last
cleared the subcategory the row had just brought with it. On an income transaction
the two reads could disagree about which type they were asking for, so the list
could even be the other type's.

The visible half was the empty field. The half that mattered was what happened
next: pressing *Update* without touching that field saved the emptiness, and the
row lost a subcategory you never asked to remove.

**What changed.** The form now reads the row first and asks for its categories
once it knows whether the row is income or expense, and the subcategory is
cleared only when you actually change the category — which is the one case where
keeping it would leave a subcategory from a different category behind.

**If a subcategory is missing.** This release stops the loss; it cannot bring back
a value an earlier edit already wrote away. Open the transaction once and pick it
again, and it will stay from then on.

Nothing else changes. The database is untouched, so there is no upgrade step and
no waiting on first launch.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.9.0] - 2026-10-28 — every month, and a spreadsheet

Two gaps in export closed, and one in what the app said about itself.

**One button for every month.** *Backup* → *Export every month to Drive* walks
every month that has a transaction in it and writes one JSON file per month, the
same file the month-by-month button writes. The button says which month it is on
while it runs, and the summary at the end says how many files were written. A
month you already exported is replaced, not duplicated, so running it again costs
only time — and a failure halfway says how far it got, with the months already
uploaded left in place.

**CSV for a spreadsheet.** The report card now offers *Save CSV* beside *Export
PDF*, for the same date range: one row per transaction, oldest first, with the
date, type, category, subcategory, amount and note. Android's own *Save as* dialog
picks where it goes — Downloads, a folder of yours, a cloud drive — so there is no
storage permission to grant and no Google account involved.

Nothing in the file is left to the spreadsheet to guess: fields that hold a comma,
a quote or a line break are quoted the way RFC 4180 says, amounts stay numbers
instead of turning into text, and a note that begins with `=`, `+`, `-` or `@` gets
a leading `'` — a backup file can carry text this app never typed, and a CSV that
ran what a stranger wrote would be worse than useless.

**What it will not do.** The CSV is transactions only: no totals, no chart, no
layout. That is what the PDF is for. A month with nothing in it is not exported at
all, because an empty file only makes the folder harder to read.

**Under the hood.** Every date-range query — the dashboard's month, both
statistics tabs, the exports, and the duplicate check an import runs once per row —
now reads through an index on `transactions.date`. The database upgrades itself on
first open (schema 5 → 6); no action from you, and no rows are touched.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.8.0] - 2026-10-26 — put your backups back

The app could archive a month to Google Drive, but it could not read one back.
That was the wrong half to have: a backup is only worth having if the day the
phone is lost, wiped, or replaced by a new one is not the day the history ends.
So this release adds the way back.

**Import a file.** *Backup* → *Import a backup* → *Choose a backup file* opens
Android's own file chooser; pick one of the `expense-tracker-<YYYY-MM>.json` files
this app exported (from Downloads, or wherever you saved it) and its transactions
are written back. No Google account needed for this half.

**Restore from Google Drive.** Signed in, the same card offers *Restore from
Google Drive*: it lists the months already archived in your `Expense Tracker`
folder, all of them chosen to begin with, and imports the ones you keep ticked.
Progress says which month it is on, and the summary at the end says how many
transactions arrived and how many files could not be read.

**Nothing is imported twice.** A transaction is matched on what you can see —
its day, type, amount, category, subcategory and note — rather than on the id the
backup recorded, because those ids mean nothing in a database that numbers its
rows from one. Importing the same file again therefore writes nothing, and a
restore that failed halfway can simply be run again.

Two coffees on the same day for the same amount are two transactions, not a
duplicate: the note is part of what identifies a row, and one `Coffee` with a
friend next to it is enough to tell them apart.

**What it brings with it.** A backup can name a category or subcategory this
install has never seen — its own custom ones, or the ones it seeded differently.
Those are created rather than renamed or dropped, matched on the name exactly, so
what you restore is what you had.

**What it will not do.** It does not replace or clear anything: a month you
import is added beside whatever is already stored, never on top of it. There is
no "delete the month first" switch, and no import from another app's format — the
file has to be one this app wrote. A file from a newer version of the app is
refused with a sentence saying so, rather than half-read.

Nothing else changes.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.7.1] - 2026-10-23 — budgets and recurring transactions are gone

The two features v1.7.0 added have been withdrawn: they are not wanted, and
leaving them switched off inside the app would have been code carried for no one.
The statistics breakdown is back to what it was — the amount per category and its
share of the month, with nothing to tap — and the add screen no longer offers
*Repeat monthly*. The repeat icon is gone from the dashboard.

**What happens to your data.** The database goes forward from version 4 to 5, and
that step drops the two tables those features used: your budget amounts and your
repeat rules are deleted. Every transaction stays, including the ones a repeat
rule wrote for you — those were ordinary transactions, not references to
something else. Your categories, notes and months are untouched.

**Upgrading from v1.7.0 is safe.** The version moves forward, never back, which is
the only direction SQLite and the database layer can follow. An install that
never opened v1.7.0 upgrades from version 2 straight to 5 in the same run.

Nothing else changes.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.7.0] - 2026-10-23 — a ceiling per category, and rows that come back every month

Two things the app could not do before: it could not tell you how much of a
category's spending you had used up, and it could not remember a transaction you
pay every month.

### Budgets

The Expense tab of *Statistics* now measures each category against a ceiling you
set. Tap a row to type a monthly amount — the row grows a bar that stays green
while there is room, turns amber in the last fifth, and goes red once it is
passed, with what is left (or how far over) next to the amount. Tap again to
change it, or press *Remove* to drop it. A category with a ceiling but no spending
this month still shows, at zero spent, so it can always be reached again.

Ceilings are monthly and per category, in the sense the breakdown already uses:
the subcategory where there is one, the category otherwise. They are not tied to
a particular month's figures — one amount per category, compared against whatever
that month's spending turns out to be.

### Recurring transactions

The add screen has a *Repeat monthly* switch. Turn it on and the transaction you
save also becomes a template: on that day of each month, a new row is added for
you. It is written once, the first time the app is opened that month, and never
for a month that has already gone by — so nothing silently appears in your history
for the weeks the phone was in a drawer.

The repeat icon on the dashboard opens the list. Switch a template off to pause it
without losing the history, or swipe it to delete it — the transactions it already
made stay. Days are held between the 1st and the 28th so that February has the day
too. A template is created from a transaction, not from its own form: one screen
decides what a transaction is, and adding a second one would be two places to keep
in step.

### Upgrading

The database went from version 2 to 4 across these two features. Both steps only
add a table, so an existing install keeps every transaction, every category and —
from 3 onwards — every budget. Nothing is rewritten and nothing is migrated by
hand.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.6.1] - 2026-10-22 — the last row is no longer behind the add button

Scrolled all the way down, the dashboard's list ended underneath the *Transaction*
button floating over it. The newest entry — the one just typed — was the one covered.
The list now reserves room for the button, so the last row sits above it.

Nothing else changes.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.6.0] - 2026-10-22 — the dashboard's month, named on the dashboard

The month the dashboard is showing now says so above the summary card, and tapping
that name changes it. Before, the month lived behind a calendar icon in the app bar:
it changed the screen without ever saying which month you were now looking at, and
it asked for a *day* — through the platform's date picker — when the dashboard only
ever filters by month.

The picker now offers months only, one year at a time, from January 2020 up to the
current month. Months outside that range are still shown, greyed and unselectable,
rather than quietly missing. The chosen month comes back as the first day of that
month, so nothing in the app has to decide what a carried-over day would mean.

The statistics page keeps its own month and its own picker: the two screens are
opened one at a time and were never meant to move together, so a shared selection
would make opening one silently change the other.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.5.0] - 2026-10-22 — hide the balance, and a navigation bar that stays dark

Two changes, one from each of us.

**Hide the balance.** The month's balance is the first figure on the first screen,
readable by anyone the phone is handed to or held in front of. The eye on the
balance row now takes it off the screen — you get `Rp ••••••` in its place, and the
row keeps its height so nothing moves — and a tap on the same eye puts it back.
The choice is remembered for the next launch. Income and expense stay visible: those
are the entries you just made, not the figure worth hiding. An install that never
touches the eye sees the card exactly as before.

**The navigation bar stops coming out white in dark mode.** On Android 15 and newer
the system ignores an app's own navigation bar colour: it makes the bar transparent
and paints a translucent layer over it, white or black depending on which way it
believes the app points. On a Xiaomi on Android 16 it believed "light" while the app
was in its dark theme, so a dark bar came out light grey — the app's colour with
white over it. The app now switches that automatic layer off, so the bar shows the
page behind it, and the icons follow the app's theme as before.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.4.3] - 2026-10-22 — PDF reports of any date range

The Backup screen can now build a PDF report. Pick a range, tap *Export PDF*, and
Android's share sheet decides where it goes: Files, a chat, mail, or a PDF viewer.
It needs no Google account, works offline, and asks for no storage permission.

The report is A4 and prints the range at the top, a summary (income, expense,
balance), a breakdown per category for both sides, then every transaction with
its date, `Category - Subcategory`, note, and amount in green or red. Long ranges
run onto more pages, with the table header repeated and `Page x of y` at the foot.

Two notes on it. Emoji or Chinese, Japanese and Korean characters in a note come
out blank — the PDF is set in a built-in Latin font, and bundling a Unicode one
would add about half a megabyte to the APK for scripts most notes do not use.
Second: the file is written to the app's own cache and handed straight to the app
you choose, so it is worth treating it like any document full of your
transactions.

The range is independent of the Drive export: the Drive side still archives one
month at a time as JSON.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

## [1.4.2] - 2026-10-21 — releases are now built and published by CI

Mostly a pipeline release. From this version on, pushing the version tag builds
the APK on GitHub's runner, checks the signing certificate, and attaches it to
the release under both names. The APK itself is still signed with the same
certificate, so it installs in place over v1.4.1 and keeps everything.

The one fix it carries: the system navigation bar now follows the app's own
theme. With the app set to dark while the phone is in light mode, the bar under
the dashboard stayed white — a strip of another app. It now matches the page,
with its buttons inverted to stay legible.

If you are on v1.4.1 or older, the updater offers this like any other release;
there is nothing new to see inside the app. If you are on v1.2.0 — the version
stuck on the splash screen — install `expense-tracker-1.4.2.apk` (or
`app-release.apk`, the same file) by hand from this page; the stuck build cannot
update itself.

**Installing.** Download the APK attached here, or use *Backup* → *Check for
updates*. If an older debug-signed build of this app is installed, uninstall it
first: Android refuses to update across a different signing key, and uninstalling
deletes the local database. The app is not on Google Play.

**Verifying what you downloaded.** The build details below carry this APK's
SHA-256, and the signing certificate is public: SHA-1
`b2f50e9c44f5724b9e17b57bd7b6a3e624f42cae` (the Console shows it colon-separated
as `B2:F5:0E:9C:44:F5:72:4B:9E:17:B5:7B:D7:B6:A3:E6:24:F4:2C:AE`). The README
section *Verifying a download*
(https://github.com/Zierch/expense_tracker#verifying-a-download) has the two
commands. Install from this page only: a copy forwarded through a chat app cannot
be checked against anything.

**Google Drive backup.** Sign-in runs on an OAuth consent screen that is still in
*Testing*, so only accounts on the test-user list can use it. Ask the maintainer
to add the Google address you want to export from, then use *Backup* → *Sign in
with Google* → *Export*. The JSON file is written to
`My Drive/Expense Tracker/expense-tracker-<YYYY-MM>.json` **in your own Drive**;
re-exporting the same month replaces that file. Nothing is uploaded anywhere
except when you press Export, and the app only requests the `drive.file` scope, so
it can only see the files it created itself.

**Privacy.** No analytics, no ads, no accounts, no server of ours. The update
check contacts GitHub's public release API and carries no account or personal
data — your IP address and a User-Agent string, as with any page load; details in
`PRIVACY.md`. Android Auto Backup and device-to-device transfer are disabled,
which means the phone's copy is the only copy unless you export it.

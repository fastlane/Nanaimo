# Working on Nanaimo

Nanaimo parses and writes property lists. [Xcodeproj](https://github.com/fastlane/Xcodeproj) uses it to read and write Xcode projects.

## Checks

CI runs these, run them before pushing:

- `bundle exec rake spec`: the specs, on Ruby 2.7 and later, and on JRuby
- `bundle exec rake rubocop`: RuboCop, on Ruby 3.2

## Rules

- When Nanaimo and Xcode write a project differently, follow [Xcodeproj's guide](https://github.com/fastlane/Xcodeproj/blob/master/docs/XcodeFormat.md). Check what Xcode does, don't guess.
- Every project in `spec/fixtures/` must be written exactly as it was read. To cover a new rule, add a small project saved by Xcode.
- A fix comes with a spec that fails without it.
- One concern per pull request.
- Release notes are made from pull request titles: write the title for users, and don't edit `CHANGELOG.md`.

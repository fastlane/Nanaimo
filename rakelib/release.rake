# frozen_string_literal: true

desc 'Print the release notes of the current version from CHANGELOG.md'
task :notes do
  changelog = File.read('CHANGELOG.md', encoding: 'UTF-8')
  notes = changelog[/^## #{Regexp.escape(current_version)} .*?\n(.*?)(?=^## |\z)/m, 1].to_s.strip
  abort "CHANGELOG.md has no notes for #{current_version}" if notes.empty?

  puts notes
end

def current_version
  File.read('lib/nanaimo/version.rb')[/VERSION = '([^']+)'/, 1]
end

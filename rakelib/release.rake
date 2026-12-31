# frozen_string_literal: true

# Release notes are the titles of the pull requests merged since the last release, as in fastlane.
# `changelog` and `version_bump` need the GitHub CLI, logged in: https://cli.github.com

desc 'Print the release notes since a version (default: the current one)'
task :changelog, [:since] do |_t, args|
  puts release_notes(args[:since] || current_version)
end

desc 'Set the next version (major, minor or patch) and add its release notes to CHANGELOG.md'
task :version_bump, [:type] do |_t, args|
  index = %w[major minor patch].index(args[:type])
  abort 'Usage: rake version_bump[major|minor|patch]' unless index

  old_version = current_version
  parts = old_version.split('.').map(&:to_i)
  parts[index] += 1
  parts.fill(0, index + 1)
  new_version = parts.join('.')
  notes = release_notes(old_version)
  abort "No changes since #{old_version}" if notes.empty?

  replace_once('lib/nanaimo/version.rb', "VERSION = '#{old_version}'", "VERSION = '#{new_version}'")
  replace_once('Gemfile.lock', "    nanaimo (#{old_version})\n", "    nanaimo (#{new_version})\n")
  replace_once('CHANGELOG.md', /^## /, "## #{new_version} (#{Time.now.strftime('%Y-%m-%d')})\n\n#{notes}\n\n\n## ")
  puts "#{old_version} -> #{new_version}: check the notes in CHANGELOG.md, then open a pull request"
end

desc 'Print the release notes of the current version from CHANGELOG.md'
task :notes do
  changelog = File.read('CHANGELOG.md', encoding: 'UTF-8')
  notes = changelog[/^## #{Regexp.escape(current_version)} .*?\n(.*?)(?=^## |\z)/m, 1].to_s.strip
  abort "CHANGELOG.md has no notes for #{current_version}" if notes.empty?

  # GitHub links #1 and @user itself in releases and pull requests, but not in files
  puts notes.gsub(/\[([#@][\w-]+(?:\[bot\])?)\]\([^)]+\)/, '\1')
end

def current_version
  File.read('lib/nanaimo/version.rb')[/VERSION = '([^']+)'/, 1]
end

def replace_once(path, old, new)
  content = File.read(path, encoding: 'UTF-8')
  abort "#{path}: could not find #{old.inspect}" unless content.sub!(old) { new }
  File.write(path, content)
end

# One line per pull request merged to master since the tag, newest first
def release_notes(tag)
  lines = commits_since(tag).reverse.map do |commit|
    name = commit['author']['name']
    pull_request = commit['associatedPullRequests']['nodes'].find { |pr| pr['merged'] && pr['baseRefName'] == 'master' }
    next "* #{commit['message'].lines.first.strip} via #{name}" unless pull_request

    number = pull_request['number']
    link = "[##{number}](https://github.com/fastlane/Nanaimo/pull/#{number})"
    "* #{pull_request['title']} (#{link}) via #{name}#{author_link(pull_request['author'])}"
  end
  # A merge commit and the commits it brings in have the same pull request
  lines.uniq { |line| line[/ \(\[#\d+\]\S+ via /] || line }.join("\n")
end

def author_link(author)
  return unless author

  login = author['login']
  return " ([@#{login}[bot]](https://github.com/apps/#{login}))" if author['__typename'] == 'Bot'

  " ([@#{login}](https://github.com/#{login}))"
end

def commits_since(tag)
  require 'json'
  require 'open3'
  query = <<-GRAPHQL
    query($tag: String!, $after: String) {
      repository(owner: "fastlane", name: "Nanaimo") {
        ref(qualifiedName: $tag) {
          compare(headRef: "master") {
            commits(first: 100, after: $after) {
              pageInfo { hasNextPage endCursor }
              nodes {
                message
                author { name }
                associatedPullRequests(first: 10) {
                  nodes { number title merged baseRefName author { login __typename } }
                }
              }
            }
          }
        }
      }
    }
  GRAPHQL

  commits = []
  after = nil
  loop do
    command = ['gh', 'api', 'graphql', '-f', "query=#{query}", '-f', "tag=refs/tags/#{tag}"]
    command += ['-f', "after=#{after}"] if after
    output, status = Open3.capture2(*command)
    abort 'Could not read the commits from GitHub' unless status.success?
    ref = JSON.parse(output)['data']['repository']['ref']
    abort "There is no tag #{tag} on GitHub" unless ref
    page = ref['compare']['commits']
    commits += page['nodes']
    return commits unless page['pageInfo']['hasNextPage']

    after = page['pageInfo']['endCursor']
  end
end

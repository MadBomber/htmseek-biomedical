# frozen_string_literal: true

require_relative "lib/htmseek/biomedical/version"

Gem::Specification.new do |spec|
  spec.name        = "htmseek-biomedical"
  spec.version     = Htmseek::Biomedical::VERSION
  spec.authors     = [ "Dewayne VanHoozer" ]
  spec.summary     = "The biomedical domain for HTMseek"
  spec.description = "A plugin for HTMseek, a Rails application on the HTM gem. It is the domain of collections of medical texts: " \
                     "which genes, diseases, chemicals and other things are named in them, how medical English says that two of them are related, " \
                     "the MeSH headings as a vocabulary, and the words that people and the robots are told."
  spec.homepage    = "https://github.com/MadBomber/htmseek-biomedical"
  spec.license     = "MIT"

  # As the application. HTMseek is an application and no gem, so it is no dependency here: README.md says which
  # state of it this version is built against.
  spec.required_ruby_version = ">= 4.1"

  spec.metadata = {
    "source_code_uri"       => spec.homepage,
    "changelog_uri"         => "#{spec.homepage}/blob/main/CHANGELOG.md",
    "rubygems_mfa_required" => "true",
    "allowed_push_host"     => "https://rubygems.org"
  }

  # config/ has the profile of the domain. test/ is in it, with prompts.json: the application's own test of what the
  # robots are told in a biomedical collection compares with that file
  spec.files         = Dir.chdir(__dir__) { Dir.glob(%w[lib/**/*.rb config/**/*.yml test/**/*.rb test/**/*.json docs/manual.md README.md CHANGELOG.md LICENSE]) }
  spec.require_paths = [ "lib" ]
end

# frozen_string_literal: true

require_relative "biomedical_case"

# What a plugin may name of the application: this one and its tests keep to the list (docs/writing-plugins/api.md there)
class BiomedicalNamesTest < Minitest::Test
  include Htmseek::Contracts::Names

  def folder = Pathname(__dir__).join("..").expand_path
  def tests  = Pathname(__dir__)
end

# frozen_string_literal: true

require_relative "../../htmseek/test_helper"
require_relative "../../../lib/htmseek/contracts"

# What the domain that comes with HTMseek promises
class BiomedicalDomainTest < Minitest::Test
  include Htmseek::Contracts::Domain

  def domain = Htmseek::Biomedical::DOMAIN

  # HTM has one of its own by this name: a memory that was read with that one is not read anew
  def test_the_profile_is_the_one_htm_has
    own = File.read(domain.profile_dir.join("biomedical.yml"))

    assert_equal File.read(File.join(Gem.loaded_specs["htm"].full_gem_path, "lib/htm/domains/biomedical.yml")), own
  end
end

class BiomedicalViewsTest < Minitest::Test
  include Htmseek::Contracts::Views

  def views       = [ Htmseek::Biomedical::KARYOGRAM ]
  def assets      = Rails.root.join("plugins/biomedical/public")
  def plugin_name = "biomedical"
end

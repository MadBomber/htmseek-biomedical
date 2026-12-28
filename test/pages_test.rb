require "test_helper"
require_relative "../../htmseek/crew_fakes"
require_relative "../../support/gone_plugins"

# What the domain brings to the pages of its collections, and to no others
class BiomedicalPagesTest < ActionDispatch::IntegrationTest
  include GonePlugins

  setup { @medical, @plain = %w[biomedical general].map { make_collection("Of #{it}", domain: it) } }

  def page_of(collection) = get(collection_path(collection)) && JSON.parse(css_select("script#htmseek").first.text)

  test "only its collections draw chromosomes and speak of genes" do
    pages = [ @medical, @plain ].map { page_of(it) }

    assert_equal [ %w[biomedical.karyogram], [] ], pages.map { |page| page["views"]["overview"].map { it["id"] } }
    assert_equal [ "genes, diseases and drugs", "diseases, drugs and genes", "Down syndrome" ], pages.first["wording"].values_at("mentions", "looked_up", "hub")
    assert_equal [ "names", nil, nil ], pages.last["wording"].values_at("mentions", "looked_up", "hub")
    assert_equal "the day a trial was registered", Htmseek::Health.dated(@medical.domain)
    assert_equal [ true, false ], pages.map { |page| page["kinds"].any? { it["type"] == "gene" } }
  end

  test "the robots are told that they write for a medical researcher" do
    remember_document("one", collection: @medical, kind: "shelf", source: nil, text: "Exercise helps.")
    said = Htmseek::Crew::Words.of(Htmseek::Dataset.read(@medical.namespace))

    assert_match(/for a medical researcher.*the same disease/m, said.put(Htmseek::Crew::Writer::PROMPT))
    assert_match(/1 medical article/, said.put(Htmseek::Crew::Planner::PROMPT, count: 1, years: "2026", topics: "x"))
  end

  # HTM has a profile of this name too, which would be read in its place
  test "the profile that HTM brings itself is not read when the plugin is gone" do
    without("biomedical") { assert_equal %w[person organization location product event], @medical.within { HTM::Domain.active.type_names } }
    assert_includes @medical.within { HTM::Domain.active.type_names }, "gene"
  end
end

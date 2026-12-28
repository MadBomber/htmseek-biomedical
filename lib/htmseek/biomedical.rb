# frozen_string_literal: true

require_relative "biomedical/relations"
require_relative "biomedical/words"

module Htmseek
  # How medical texts are read
  module Biomedical
    # The places are those the page has always used
    KINDS = [
      EntityKind.new(type: "disease",            label: "Disease",            plural: "Diseases",             place: 1),
      EntityKind.new(type: "chemical",           label: "Chemical",           plural: "Chemicals",            place: 2, asked: "drugs and chemicals"),
      EntityKind.new(type: "gene",               label: "Gene",               plural: "Genes",                place: 3, asked: "genes and proteins"),
      EntityKind.new(type: "biological_process", label: "Biological process", plural: "Biological processes", place: 4, asked: "processes and procedures"),
      EntityKind.new(type: "anatomy",            label: "Anatomy",            plural: "Anatomy",              place: 5, asked: "parts of the body"),
      EntityKind.new(type: "cell_type",          label: "Cell type",          plural: "Cell types",           place: 6),
      EntityKind.new(type: "variant",            label: "Variant",            plural: "Variants",             place: 7),
      EntityKind.new(type: "species",            label: "Species",            plural: "Species",              place: 8),
      EntityKind.new(type: "cell_line",          label: "Cell line",          plural: "Cell lines")
    ].freeze

    # The headings of the National Library of Medicine. A source that brings
    # them itself registers the same.
    MESH = Vocabulary.new(name: "mesh", title: "MeSH", item: "heading", address: "https://meshb.nlm.nih.gov/record/ui?ui=%s")

    KARYOGRAM = View.new(id: "biomedical.karyogram", slot: :overview, title: "Karyogram", script: "/plugins/biomedical/karyogram.js", domain: "biomedical", order: 10)

    DOMAIN = Domain.new(
      name: "biomedical", title: "Biomedical",
      profiles: %w[biomedical], profile_dir: Pathname(__dir__).join("../../config/domains").expand_path,
      kinds: KINDS, relations: Reading::RELATIONS, wording: Words::WORDING, briefing: Words::BRIEFING,
      questions: Words::QUESTIONS, offers: Words::OFFERS, vocabularies: [ MESH ],
      authorities: { "mesh" => "MeSH", "hgnc" => "HGNC genes", "go" => "Gene Ontology" }
    )
  end
end

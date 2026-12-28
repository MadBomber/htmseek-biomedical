# frozen_string_literal: true

module Htmseek
  # How medical texts are read. The cues, questions and authorities are still in
  # the core (lib/htmseek/knowledge) and come here with step 2.5.
  module Biomedical
    # HTM brings the profile. The places are those the page has always used.
    DOMAIN = Domain.new(
      name: "biomedical", title: "Biomedical", profiles: %w[biomedical],
      kinds: [
        EntityKind.new(type: "disease",            label: "Disease",            plural: "Diseases",             place: 1),
        EntityKind.new(type: "chemical",           label: "Chemical",           plural: "Chemicals",            place: 2),
        EntityKind.new(type: "gene",               label: "Gene",               plural: "Genes",                place: 3),
        EntityKind.new(type: "biological_process", label: "Biological process", plural: "Biological processes", place: 4),
        EntityKind.new(type: "anatomy",            label: "Anatomy",            plural: "Anatomy",              place: 5),
        EntityKind.new(type: "cell_type",          label: "Cell type",          plural: "Cell types",           place: 6),
        EntityKind.new(type: "variant",            label: "Variant",            plural: "Variants",             place: 7),
        EntityKind.new(type: "species",            label: "Species",            plural: "Species",              place: 8),
        EntityKind.new(type: "cell_line",          label: "Cell line",          plural: "Cell lines")
      ],
      wording: Wording.new(reader: "medical researcher", documents: "medical articles", mentions: "genes, diseases and drugs",
                           subject: "medicine", corpus: "PubMed",
                           examples: [ "obstructive sleep apnea in children", "does exercise help people think more clearly", "myeloid leukemia of Down syndrome",
                                       "caregivers under stress", "muscle strength in the last 5 years" ])
    )
  end
end

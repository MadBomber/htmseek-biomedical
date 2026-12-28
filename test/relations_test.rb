# frozen_string_literal: true

require_relative "../../htmseek/test_helper"

# What the rules of medical English read, beyond those that the core's own tests have
class BiomedicalRelationsTest < Minitest::Test
  Extractor = Htmseek::Knowledge::Extractor

  # @param specs [Array(String, String)] a name in the text, and its type
  # @return [Array<Array>] how each relation is called, and which way it goes
  def read(text, *specs)
    mentions = specs.each_with_index.map { |(surface, type), at| Extractor::Mention.new(entity_id: at + 1, type:, surface:, at: text.index(surface)) }
    Extractor.new(Htmseek::Biomedical::DOMAIN.relations, allows: ->(*) { true }).triples(text, mentions).map { [ it.subject_id, it.predicate, it.object_id, it.negated ] }
  end

  def test_what_is_raised_in_a_disease_tells_of_it
    assert_equal [ [ 1, :biomarker_for, 2, false ] ], read("TREM2 is elevated in dementia.", %w[TREM2 gene], %w[dementia disease])
  end

  def test_where_a_gene_is_active
    assert_equal [ [ 1, :expressed_in, 2, false ] ], read("NKCC1 expression in hippocampus.", %w[NKCC1 gene], %w[hippocampus anatomy])
  end

  def test_what_lowers_a_gene_regulates_it
    assert_equal [ [ 1, :regulates, 2, false ] ], read("The drug downregulates TP53.", %w[drug chemical], %w[TP53 gene])
  end

  def test_a_drug_and_a_cohort
    assert_equal [ [ 1, :treats, 2, false ] ], read("Cytarabine treats leukemia.", %w[Cytarabine chemical], %w[leukemia disease])
    assert_equal [ [ 1, :treats, 2, true ] ], read("Cytarabine did not improve leukemia.", %w[Cytarabine chemical], %w[leukemia disease])
    assert_equal [ [ 1, :has_phenotype, 2, false ] ], read("Patients with trisomy developed leukemia.", %w[trisomy disease], %w[leukemia disease])
  end
end

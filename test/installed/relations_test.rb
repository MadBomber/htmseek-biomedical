# frozen_string_literal: true

require "htmseek/contracts/installed"
return unless Htmseek::Contracts::Installed.run?(__FILE__)

require "htmseek/test_helper"
require "support/sentences"

# What the rules of medical English make of every sentence that the core's own
# tests read with a made-up domain, and of a few that only medicine has
class BiomedicalRelationsTest < Minitest::Test
  include InTheCollection
  include Sentences::Relations

  def domain = Htmseek::Biomedical::DOMAIN

  def test_what_is_raised_in_a_disease_tells_of_it
    assert_equal :biomarker_for, only("TREM2 is elevated in dementia.", [ "TREM2", :gene ], [ "dementia", :disease ]).predicate
  end

  def test_what_lowers_a_gene_regulates_it
    assert_equal :regulates, only("The drug downregulates TP53.", [ "drug", :chemical ], [ "TP53", :gene ]).predicate
  end

  def test_where_a_gene_is_active
    assert_equal :expressed_in, only("NKCC1 expression in hippocampus.", [ "NKCC1", :gene ], [ "hippocampus", :anatomy ]).predicate
  end
end

class BiomedicalTriplesTest < Minitest::Test
  include Sentences::Triples

  def domain = Htmseek::Biomedical::DOMAIN

  # One of each cue, with the first or the second as its subject
  CUES = [
    [ "GATA1 leads to leukemia.",                       "gene", "disease",      :causes, 1 ],
    [ "Leukemia due to benzene.",                       "disease", "chemical",  :causes, 2 ],
    [ "Obesity is a risk factor for apnea.",            "disease", "disease",   :predisposes_to_condition, 1 ],
    [ "GATA1 predicted the leukemia.",                  "gene", "disease",      :biomarker_for, 1 ],
    [ "Leukemia showed elevated GATA1.",                "disease", "gene",      :biomarker_for, 2 ],
    [ "GATA1 is linked to leukemia.",                   "gene", "disease",      :gene_associated_with_condition, 1 ],
    [ "Leukemia harbours GATA1.",                       "disease", "gene",      :gene_associated_with_condition, 2 ],
    [ "Cytarabine used against leukemia.",              "chemical", "disease",  :treats, 1 ],
    [ "Leukemia responds to cytarabine.",             "disease", "chemical",  :treats, 2 ],
    [ "Apnea is common in obesity.",                    "disease", "disease",   :has_phenotype, 2 ],
    [ "Trisomy is characterized by apnea.",             "disease", "disease",   :has_phenotype, 1 ],
    [ "DYRK1A inhibits TP53.",                          "gene", "gene",         :regulates, 1 ],
    [ "DYRK1A binds TP53.",                             "gene", "gene",         :interacts_with, 1 ],
    [ "NKCC1 enriched in hippocampus.",                 "gene", "anatomy",      :expressed_in, 1 ],
    [ "Hippocampus expresses NKCC1.",                   "anatomy", "gene",      :expressed_in, 2 ],
    [ "Hippocampus is part of brain.",                  "anatomy", "anatomy",   :part_of, 1 ]
  ].freeze

  def test_each_cue_and_its_direction
    CUES.each do |text, first, second, predicate, subject|
      names = text.delete(".").split.values_at(0, -1)

      assert_equal [ [ predicate, subject ] ], triples(text, [ names[0], first ], [ names[1], second ]).map { [ it.predicate, it.subject_id ] }, text
    end
    assert_equal domain.relations.cues.map { [ it.predicate, it.direction ] }.uniq.size, CUES.map { |_, _, _, predicate, subject| [ predicate, subject ] }.uniq.size,
                 "every cue has its sentence"
  end
end

class BiomedicalStudiedTest < Minitest::Test
  include Sentences::Studied

  def domain = Htmseek::Biomedical::DOMAIN
end

# frozen_string_literal: true

require_relative "../../htmseek/test_helper"
require_relative "../../support/offered_questions"

# What the domain says of medical texts beside their relations: which words and
# last sentences tell nothing, and which numbers are part of a name
class BiomedicalBriefingTest < Minitest::Test
  Crew = Htmseek::Crew
  Text = Crew::Text

  def briefing = Htmseek::Biomedical::DOMAIN.briefing

  def article(text) = Crew::Evidence.new(id: 1, kind: "article", status: "asserted", title: "On knees", article_id: 1, year: 2020, text: "On knees. #{text}", briefing:)

  def test_the_conclusion_is_the_last_sentence_about_the_study
    [ "The trial was registered.", "ClinicalTrials.gov Identifier NCT01.", "Copyright 2020 The Authors.", "Elsevier © 2020." ].each do |closing|
      assert_equal "Bending helped.", article("Knees were bent. Bending helped. #{closing}").conclusion, closing
    end
    assert_equal "Knees were bent again.", article("Bending helped. Knees were bent again.").conclusion
  end

  def test_what_is_read_first_has_the_conclusion_and_not_the_registration
    assert_equal "On knees. Knees were bent. Bending helped.", article("Knees were bent. Bending helped. The trial was registered.").excerpt("knees bent", 2)
  end

  def test_patients_tell_no_medical_text_from_another
    assert_equal %w[slept], Text.words("The patients slept", briefing.ignored)
    assert_equal %w[slept], Crew::Words.new(Htmseek::Biomedical::DOMAIN).words_in("A patient slept")
    assert_equal 1.0, Text.shared("Children slept", "patients slept", briefing.ignored)
  end

  def test_the_number_in_a_name_is_no_number_of_the_study
    assert_equal Text.numbers("In 12 people"), Text.numbers("In 12 people with trisomy 21 or COVID-19 on chromosome 21, hsa-21, in phase 2", briefing.numbered)
  end
end

class BiomedicalQuestionsTest < Minitest::Test
  include OfferedQuestions

  def domain = Htmseek::Biomedical::DOMAIN
end

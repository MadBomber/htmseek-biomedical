# frozen_string_literal: true

require "htmseek/contracts/installed"
return unless Htmseek::Contracts::Installed.run?(__FILE__)

require "htmseek/test_helper"

# What the robots are told in a biomedical collection with a PubMed source,
# letter for letter as they were measured. prompts.json was written before the
# words came from the domain. Whoever changes a word measures the crew again.
class BiomedicalPromptsTest < Minitest::Test
  Crew  = Htmseek::Crew
  Tools = Crew::Tools
  Run   = Data.define(:words)

  TOLD = JSON.parse(File.read(File.expand_path("../prompts.json", __dir__)))

  def words = @words ||= Crew::Words.of(HtmseekTestRows.dataset(documents: [ { **HtmseekTestRows.article(1, "Trisomy"), kind: "pubmed" } ], domain: Htmseek::Biomedical::DOMAIN))

  def instructions
    { "librarian" => Crew::Librarian, "cataloguer" => Crew::Cataloguer, "analyst" => Crew::Analyst, "writer" => Crew::Writer, "skeptic" => Crew::Skeptic }
      .transform_values { it::PROMPT }.merge("counted" => Crew::Writer::COUNTED, "strict" => Crew::Skeptic::STRICT, "opening" => Crew::Skeptic::OPENING,
                                         "told" => Crew::Skeptic::TOLD, "came" => Crew::Skeptic::CAME, "against" => Crew::Skeptic::AGAINST)
  end

  def test_the_instructions
    instructions.each { |name, text| assert_equal TOLD["prompts"][name], words.put(text), name }
    assert_equal TOLD["prompts"]["planner"], words.put(Crew::Planner::PROMPT, count: 3, years: "2001 to 2003", topics: "sleep, exercise")
    assert_equal TOLD["prompts"]["answers"], words.put(Crew::Skeptic::ANSWERS, question: "Why?")
  end

  # What stands under a copied answer
  def test_the_texts = assert_equal("PubMed abstracts", words.texts)

  # Somebody who asks for a chart of these asks for all, and of nothing else that is a kind
  def test_the_words_for_everything
    before = %w[all everything any disease drug chemical gene treatment topic journal pubmed entity heading year]

    assert_equal Crew::Text.words(before.join(" ")).sort, words.everything.sort
  end

  def test_the_tools
    TOLD["tools"].each do |name, told|
      tool = Tools.const_get(name).new(Run.new(words))

      assert_equal told, { "description" => tool.description, "parameters" => tool.parameters_schema }, name
    end
  end
end

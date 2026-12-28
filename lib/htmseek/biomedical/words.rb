# frozen_string_literal: true

module Htmseek
  module Biomedical
    # What people and robots are told about medical texts
    module Words
      WORDING = Wording.new(
        reader: "medical researcher", documents: "medical articles", mentions: "genes, diseases and drugs", subject: "medicine",
        looked_up: "diseases, drugs and genes", hub: "Down syndrome", dated: "the day a trial was registered",
        examples: [ "obstructive sleep apnea in children", "does exercise help people think more clearly", "myeloid leukemia of Down syndrome",
                    "caregivers under stress", "muscle strength in the last 5 years",
                    "What does the immune system look like in people with Down syndrome?", "Which drugs are studied in leukemia?",
                    "How did the number of articles about exercise change over the years?", "What is known about Alzheimer disease in adults with Down syndrome?",
                    "Does exercise help balance in people with Down syndrome?", "Which genes on chromosome 21 are linked to disease?" ]
      )

      # The robots were measured with these words. Whoever changes one measures them again.
      BRIEFING = Briefing.new(
        topic: "disease", act: "treatment",
        named: { "disease" => "diseases", "gene" => "genes", "drug" => "drugs", "treatment" => "treatments" },
        sought: %w[drugs genes diseases treatments],
        listing: 'For "which drugs are given for asthma": about asthma, type chemical.',
        types: { "chemical" => "drugs", "biological_process" => "treatments and procedures" },
        subjects: %w[leukemia exercise],
        ignored: %w[patient patients],
        numbered: /\b(?:trisomy|chromosomes?|hsa|type|phase|grade|covid)[- ]\d+\b/i,
        closing: /regist|clinicaltrials|copyright|©/i
      )

      QUESTIONS = [
        QuestionForm.new(pattern: /\A(?:what|which drugs?) treats? (?<name>.+?)\??\z/i, asks: "disease", answers: "chemical", text: "What treats %s?"),
        QuestionForm.new(pattern: /\Awhich genes are linked to (?<name>.+?)\??\z/i, asks: "disease", answers: "gene", text: "Which genes are linked to %s?")
      ].freeze

      # A treatment comes first, else a substance, else what the topic is about
      OFFERS = [
        Offer.new(text: "Does %s help people with %s?", of: :term, beside: "disease", only: /(?:therapy|training|exercise|rehabilitation|vaccination)\z/i),
        Offer.new(text: "What do the trials report about %s in %s?", of: "chemical", beside: "disease", except: /\Aplacebo\z/i),
        Offer.new(text: "What do the articles say about %s and %s?", of: :topic, beside: "disease")
      ].freeze
    end
  end
end

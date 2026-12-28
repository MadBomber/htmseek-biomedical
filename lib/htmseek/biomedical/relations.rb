# frozen_string_literal: true

module Htmseek
  module Biomedical
    # How medical English says that two things are related. The sentences of the
    # collection were read by hand to find out which of these can be trusted.
    module Reading
      def self.forward(predicate, pattern) = Cue.new(predicate:, pattern:)
      def self.reverse(predicate, pattern) = Cue.new(predicate:, pattern:, direction: :reverse)

      # Words that flip a cue to a denial when they sit in the between-text.
      NEGATION = /\b(?:no|not|n't|without|neither|nor|fail(?:s|ed)?|lack(?:s|ing|ed)?|
                     absence|unrelated|unlikely|did\s+not|does\s+not|was\s+not|were\s+not|
                     insufficient|unchanged|unaffected|unable)\b/x

      # Cohort wording: a disease named as the people studied, not as a finding.
      # The disease after such a phrase is the one the sentence is "about".
      BEFORE = /\b(?:patients?|children|adults?|individuals?|people|persons?|women|men|
                    infants?|subjects?|participants?|cases?|mice|models?|population|
                    newborns?|youth|toddlers?|girls?|boys?|volunteers?)\b
                 [\s,]*(?:with|and|who\s+had)\s+\z/xi

      # A cohort noun right after a mention: "Down syndrome patients", the
      # adjectival form that names the base condition of the people studied.
      AFTER = /\A[\s,]*(?:patients?|children|adults?|individuals?|people|persons?|cases?|
                                 participants?|subjects?)\b/xi

      # Between-text that breaks a cohort reading: a comma or "or" (an
      # enumeration of conditions, not one having another), a second "... with"
      # cohort (two separate groups), or a word that sets the two apart rather
      # than relates them.
      APART = %r{,|/|\bor\b|
                        \b(?:and|or)\s+(?:people|patients|those|individuals|adults|children|women|men)\s+with\b|
                        \b(?:independent\s+of|regardless|rather\s+than|compared\s+(?:with|to)|
                            versus|vs\.?|without|exclud\w+|than|background)\b}x

      # Entities that are controls or bare group labels, never a real subject.
      SKIP_SUBJECT = /\A(?:placebo|control|usual care|saline|vehicle|sham)\b/i

      # In priority order: a surer cue beats a vaguer one for the same pair.
      CUES = [
        # causes: the subject brings the disease about
        forward("causes", /\A\W*(?:caus\w*|induc\w*|triggers?|brings?\s+about|
                                       leads?\s+to|lead\s+to|result\w*\s+in|responsible\s+for|
                                       gives?\s+rise\s+to)\b/x),
        reverse("causes", /\b(?:caused\s+by|due\s+to|induced\s+by|results?\s+from|
                                      resulting\s+from|attributable\s+to|secondary\s+to|
                                      driven\s+by|arising\s+from)\b/x),

        # predisposes_to_condition: raises the chance of the disease
        forward("predisposes_to_condition",
                /\b(?:risk\s+factor\s+for|increases?\s+the\s+risk\s+of|predispos\w*|
                    raises?\s+the\s+risk)\b/x),

        # biomarker_for: measuring the subject tells about the disease
        forward("biomarker_for",
                /\b(?:is\s+a\s+)?biomarker(?:s)?\s+(?:for|of|in)|
                    marker\s+(?:for|of)|predict\w*\s+(?:of|the)|
                    (?:is\s+|was\s+|were\s+|significantly\s+)?(?:elevated|increased|higher|raised|
                        upregulated|up-regulated|lower|reduced)\s+(?:in|among)\b/x),
        reverse("biomarker_for",
                /\b(?:had|have|has|showed|show|exhibit\w*|with)\s+(?:significantly\s+|markedly\s+)?
                    (?:elevated|increased|higher|raised|lower|reduced)\b/x),

        # gene_associated_with_condition: linked, short of causing
        forward("gene_associated_with_condition",
                /\b(?:associated\s+with|linked\s+to|candidate\s+(?:risk\s+)?(?:gene|snp)|
                    confers?\s+risk)\b/x),
        reverse("gene_associated_with_condition",
                /\b(?:associated\s+with|linked\s+to|harbou?r\w*|carries?|
                    (?:somatic\s+|germline\s+)?mutations?\s+in)\b/x),

        # treats: used against the disease or improves it
        forward("treats",
                /\b(?:treats?|treated|treatment\s+of|therapy\s+for|used\s+(?:to\s+treat|against)|
                    efficacy\s+(?:in|against|of)|improv\w*|ameliorat\w*|alleviat\w*|
                    prevent\w*|protect\w*\s+against|reduc\w*|attenuat\w*|
                    administered\b.*\btreatment\s+of|vaccine\s+(?:against|for|in)|
                    stabilis\w*\s+and\s+improv\w*)\b/x),
        reverse("treats",
                /\b(?:treated\s+with|treatment\s+with|managed\s+with|therapy\s+with|
                    received|dosed\s+with|respond\w*\s+to|salvage\s+therapy)\b/x),

        # has_phenotype: a disease shows a finding or symptom. Direction is set
        # by the cohort wording when there is one (see Extractor); these cues are
        # only the explicit ones, kept narrow so the direction is not guessed.
        reverse("has_phenotype",
                /\b(?:is\s+(?:a\s+)?(?:feature|symptom|manifestation|comorbidity|complication|
                        finding|sign|hallmark)\b|
                    common\s+in|prevalent\s+in|frequent\s+in|comorbidity\s+(?:of|in|associated))\b/x),
        forward("has_phenotype",
                /\b(?:characteri[sz]ed\s+by|manifest\w*\s+as|presents?\s+with|
                    complicated\s+by|accompanie[sd]|accompanied\s+by)\b/x),

        # regulates: raises or lowers the object's activity
        forward("regulates",
                /\b(?:regulat\w*|up-?regulat\w*|down-?regulat\w*|up-?modulat\w*|down-?modulat\w*|
                    inhibit\w*|activat\w*|suppress\w*|stimulat\w*|modulat\w*|
                    enhanc\w*|block\w*|restore\w*|phosphorylat\w*)\b/x),

        # interacts_with: the two act on or bind each other. Only strong cues:
        # being named together in one regimen ("plus", "combined with") is not an
        # interaction and was dropped.
        forward("interacts_with",
                /\b(?:binds?|bind\s+to|interacts?\s+with|synergy\s+with|
                    exhibits?\s+synergy\s+with|synergi[sz]e\w*\s+with)\b/x),

        # expressed_in: the gene is active in the tissue or cell
        forward("expressed_in",
                /\b(?:express\w*\s+in|expression\s+in|found\s+in|present\s+in|
                    enriched\s+in|localiz\w*\s+(?:to|in))\b/x),
        reverse("expressed_in",
                /\b(?:express\w*|positive\s+for)\b/x),

        # part_of: a component or a step of the object
        forward("part_of",
                /\b(?:part\s+of|component\s+of|subunit\s+of|step\s+(?:in|of)|contained\s+in)\b/x)
      ].freeze

      RELATIONS = Relations.new(
        cues: CUES, denial: NEGATION, skip_subject: SKIP_SUBJECT,
        cohort: Cohort.new(kind: "disease", predicate: "has_phenotype", before: BEFORE, after: AFTER, apart: APART),
        labels: { "gene_associated_with_condition" => "associated with", "predisposes_to_condition" => "predisposes to" },
        tried: "When the rules were written, 103 were read by hand and 89 were right; most of the others had the direction reversed."
      )
    end
  end
end

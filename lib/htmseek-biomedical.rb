# frozen_string_literal: true

require_relative "htmseek/biomedical"

Htmseek.register "htmseek-biomedical", title: "Biomedical", role: "Reads medical texts: genes, diseases, drugs and how they are related" do |plugin|
  plugin.domain Htmseek::Biomedical::DOMAIN
  # Topics as pairs of chromosomes, on the overview
  plugin.views  Htmseek::View.new(id: "biomedical.karyogram", slot: :overview, title: "Karyogram", script: "/plugins/biomedical/karyogram.js", domain: "biomedical", order: 10)
  plugin.assets Pathname(__dir__).join("../public").expand_path
end

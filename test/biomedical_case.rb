# frozen_string_literal: true

require "minitest/autorun"
require "htmseek/contracts" # of the application: its lib folder is where Ruby looks, see README.md
require Htmseek::Contracts::Names::ROOT.join("config/environment").to_s # the application: the contract of a domain asks HTM for the profile. No database is asked
require_relative "../lib/htmseek-biomedical"

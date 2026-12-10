# frozen_string_literal: true

require "spec_helper"

describe "Admin authority list" do
  # TODO: #2166 Include this in spec/spec_helper.rb instead
  include Devise::Test::IntegrationHelpers

  before { sign_in(create(:confirmed_user).tap { |user| user.add_role(:admin) }) }

  def broken_authority(name, alerts:, population:)
    create(:authority, full_name: name, morph_name: "planningalerts-scrapers/example", population_2021: population).tap do |authority|
      create_list(:alert, alerts, authority:)
    end
  end

  describe "filtered to broken" do
    before do
      broken_authority("Few Alerts Council", alerts: 1, population: 900_000)
      broken_authority("Unknown Population Council", alerts: 2, population: nil)
      broken_authority("Small Council", alerts: 2, population: 100)
      broken_authority("Most Alerts Council", alerts: 3, population: 10)
      broken_authority("Big Council", alerts: 2, population: 5_000)
      get admin_authorities_path, params: { search: "broken:" }
    end

    it "shows the alerts, last new application and population" do
      expect(response.body).to include("Alerts", "Last new application", "Population 2021", "never")
    end

    it "lists the most alerts first, then the largest population, then no population" do
      names = ["Most Alerts Council", "Big Council", "Small Council", "Unknown Population Council", "Few Alerts Council"]
      positions = names.map { |name| response.body.index(name) }
      expect(positions).to all(be_an(Integer))
      expect(positions).to eq positions.sort
    end
  end

  it "leaves the extra columns off other lists" do
    create(:authority, full_name: "Some Council")
    get admin_authorities_path
    expect(response.body).to include("Some Council")
    expect(response.body).not_to include("Last new application")
  end
end

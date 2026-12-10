# frozen_string_literal: true

require "spec_helper"

describe ApiHowtoHelper do
  it "provides urls of examples of use of the api" do
    expect(helper.api_example_latlong_url(format: "js", key: nil)).to eq("http://api.planningalerts.org.au/applications.js?lat=-33.772609&lng=150.624263&radius=4000")
    expect(helper.api_example_area_url(format: "js", key: nil)).to eq("http://api.planningalerts.org.au/applications.js?bottom_left_lat=-38.556757&bottom_left_lng=140.83374&top_right_lat=-29.113775&top_right_lng=153.325195")
    expect(helper.api_example_authority_url(format: "js", key: nil)).to eq("http://api.planningalerts.org.au/authorities/blue_mountains/applications.js")
    expect(helper.api_example_postcode_url(format: "js", key: nil)).to eq("http://api.planningalerts.org.au/applications.js?postcode=2780")
    expect(helper.api_example_suburb_state_and_postcode_url(format: "js", key: nil)).to eq("http://api.planningalerts.org.au/applications.js?postcode=2780&state=NSW&suburb=Katoomba")
  end

  it "displays the example urls nicely without an api key" do
    expect(helper.api_example_latlong_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au/applications.rss?<strong>key</strong>=[key]&amp;<strong>lat</strong>=[latitude]&amp;<strong>lng</strong>=[longitude]&amp;<strong>radius</strong>=[distance_in_metres]")
    expect(helper.api_example_area_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au/applications.rss?<strong>bottom_left_lat</strong>=[latitude]&amp;<strong>bottom_left_lng</strong>=[longitude]&amp;<strong>key</strong>=[key]&amp;<strong>top_right_lat</strong>=[latitude]&amp;<strong>top_right_lng</strong>=[longitude]")
    expect(helper.api_example_authority_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au/authorities/[name]/applications.rss?<strong>key</strong>=[key]")
    expect(helper.api_example_postcode_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au/applications.rss?<strong>key</strong>=[key]&amp;<strong>postcode</strong>=[postcode]")
    expect(helper.api_example_suburb_state_and_postcode_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au/applications.rss?<strong>key</strong>=[key]&amp;<strong>postcode</strong>=[postcode]&amp;<strong>state</strong>=[state]&amp;<strong>suburb</strong>=[suburb]")
  end

  it "displays the example urls nicely with an api key" do
    expect(helper.api_example_latlong_url_html(format: "rss", key: "123")).to eq("http://api.planningalerts.org.au/applications.rss?<strong>key</strong>=123&amp;<strong>lat</strong>=[latitude]&amp;<strong>lng</strong>=[longitude]&amp;<strong>radius</strong>=[distance_in_metres]")
    expect(helper.api_example_area_url_html(format: "rss", key: "123")).to eq("http://api.planningalerts.org.au/applications.rss?<strong>bottom_left_lat</strong>=[latitude]&amp;<strong>bottom_left_lng</strong>=[longitude]&amp;<strong>key</strong>=123&amp;<strong>top_right_lat</strong>=[latitude]&amp;<strong>top_right_lng</strong>=[longitude]")
    expect(helper.api_example_authority_url_html(format: "rss", key: "123")).to eq("http://api.planningalerts.org.au/authorities/[name]/applications.rss?<strong>key</strong>=123")
    expect(helper.api_example_postcode_url_html(format: "rss", key: "123")).to eq("http://api.planningalerts.org.au/applications.rss?<strong>key</strong>=123&amp;<strong>postcode</strong>=[postcode]")
    expect(helper.api_example_suburb_state_and_postcode_url_html(format: "rss", key: "123")).to eq("http://api.planningalerts.org.au/applications.rss?<strong>key</strong>=123&amp;<strong>postcode</strong>=[postcode]&amp;<strong>state</strong>=[state]&amp;<strong>suburb</strong>=[suburb]")
  end

  # Development builds the URLs with a port (WEB_PORT); the labels must still
  # replace the query values and leave the port alone (#2410).
  context "when the port contains the stand-in digits" do
    before { allow(helper).to receive(:api_port).and_return(11_223) }

    it "replaces only the query values" do
      expect(helper.api_example_latlong_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:11223/applications.rss?<strong>key</strong>=[key]&amp;<strong>lat</strong>=[latitude]&amp;<strong>lng</strong>=[longitude]&amp;<strong>radius</strong>=[distance_in_metres]")
      expect(helper.api_example_area_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:11223/applications.rss?<strong>bottom_left_lat</strong>=[latitude]&amp;<strong>bottom_left_lng</strong>=[longitude]&amp;<strong>key</strong>=[key]&amp;<strong>top_right_lat</strong>=[latitude]&amp;<strong>top_right_lng</strong>=[longitude]")
      expect(helper.api_example_authority_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:11223/authorities/[name]/applications.rss?<strong>key</strong>=[key]")
      expect(helper.api_example_postcode_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:11223/applications.rss?<strong>key</strong>=[key]&amp;<strong>postcode</strong>=[postcode]")
      expect(helper.api_example_suburb_state_and_postcode_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:11223/applications.rss?<strong>key</strong>=[key]&amp;<strong>postcode</strong>=[postcode]&amp;<strong>state</strong>=[state]&amp;<strong>suburb</strong>=[suburb]")
      expect(helper.api_example_all_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:11223/applications.rss?<strong>key</strong>=[key]&amp;<strong>since_id</strong>=[since_id]")
      expect(helper.api_example_date_scraped_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:11223/applications.rss?<strong>date_scraped</strong>=[date_scraped]&amp;<strong>key</strong>=[key]")
      expect(helper.api_example_authorities_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:11223/authorities.rss?<strong>key</strong>=[key]")
    end

    it "replaces only the query values when the port has the other stand-ins" do
      allow(helper).to receive(:api_port).and_return(34_433)
      expect(helper.api_example_latlong_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:34433/applications.rss?<strong>key</strong>=[key]&amp;<strong>lat</strong>=[latitude]&amp;<strong>lng</strong>=[longitude]&amp;<strong>radius</strong>=[distance_in_metres]")
      expect(helper.api_example_area_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:34433/applications.rss?<strong>bottom_left_lat</strong>=[latitude]&amp;<strong>bottom_left_lng</strong>=[longitude]&amp;<strong>key</strong>=[key]&amp;<strong>top_right_lat</strong>=[latitude]&amp;<strong>top_right_lng</strong>=[longitude]")
      expect(helper.api_example_suburb_state_and_postcode_url_html(format: "rss", key: nil)).to eq("http://api.planningalerts.org.au:34433/applications.rss?<strong>key</strong>=[key]&amp;<strong>postcode</strong>=[postcode]&amp;<strong>state</strong>=[state]&amp;<strong>suburb</strong>=[suburb]")
    end
  end

  it "leaves an api key alone that contains the stand-in digits" do
    expect(helper.api_example_latlong_url_html(format: "rss", key: "a11b22c33d44")).to eq("http://api.planningalerts.org.au/applications.rss?<strong>key</strong>=a11b22c33d44&amp;<strong>lat</strong>=[latitude]&amp;<strong>lng</strong>=[longitude]&amp;<strong>radius</strong>=[distance_in_metres]")
    expect(helper.api_example_postcode_url_html(format: "rss", key: "a11b22")).to eq("http://api.planningalerts.org.au/applications.rss?<strong>key</strong>=a11b22&amp;<strong>postcode</strong>=[postcode]")
  end
end

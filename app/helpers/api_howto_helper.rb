# typed: strict
# frozen_string_literal: true

module ApiHowtoHelper
  extend T::Sig

  include ApplicationsHelper

  # See https://sorbet.org/docs/error-reference#4002
  T.unsafe(self).include Rails.application.routes.url_helpers

  sig { params(url: String).returns(String) }
  def htmlify(url)
    # Sorry about this ugly and longwinded way of doing this
    first, query_text = url.split("?")
    query_htmlified = Rack::Utils.parse_nested_query(query_text).map do |key, value|
      safe_join([content_tag(:strong, key), "=", value])
    end
    query = safe_join(query_htmlified, "&")
    safe_join([first, "?", query])
  end

  # Replaces the stand-in value of one query parameter with a label, such as
  # "key=22" with "key=[key]". Only that parameter's value is matched, so the
  # same digits in the host, port or another parameter are left alone.
  sig { params(url: String, param: String, stand_in: String, label: String).returns(String) }
  def label_query_value(url, param, stand_in, label)
    url.sub(/([?&]#{Regexp.escape(param)}=)#{Regexp.escape(stand_in)}(?=&|\z)/, "\\1#{label}")
  end

  sig { returns(T.nilable(ApiKey)) }
  def api_key_object
    current_user&.api_keys&.first
  end

  sig { returns(T.nilable(String)) }
  def api_key
    api_key_object&.value
  end

  sig do
    params(
      format: String,
      key: T.nilable(String),
      lat: T.any(Float, String),
      lng: T.any(Float, String),
      radius: T.any(Integer, String)
    ).returns(String)
  end
  def api_example_latlong_url(
    format:, key:, lat: Rails.configuration.planningalerts_api_example_lat, lng: Rails.configuration.planningalerts_api_example_lng,
    radius: Rails.configuration.planningalerts_api_example_size
  )
    applications_url(
      host: api_host, port: api_port,
      format:, lat:, lng:, radius:, key:
    )
  end

  sig do
    params(
      format: String,
      key: T.nilable(String),
      bottom_left_lat: T.any(Float, String),
      bottom_left_lng: T.any(Float, String),
      top_right_lat: T.any(Float, String),
      top_right_lng: T.any(Float, String)
    ).returns(String)
  end
  def api_example_area_url(
    format:, key:, bottom_left_lat: Rails.configuration.planningalerts_api_example_bottom_left_lat,
    bottom_left_lng: Rails.configuration.planningalerts_api_example_bottom_left_lng,
    top_right_lat: Rails.configuration.planningalerts_api_example_top_right_lat,
    top_right_lng: Rails.configuration.planningalerts_api_example_top_right_lng
  )
    applications_url(
      host: api_host, port: api_port,
      format:,
      bottom_left_lat:, bottom_left_lng:,
      top_right_lat:, top_right_lng:,
      key:
    )
  end

  sig { params(format: String, key: T.nilable(String), authority: String).returns(String) }
  def api_example_authority_url(format:, key:, authority: Rails.configuration.planningalerts_api_example_authority)
    authority_applications_url(
      host: api_host, port: api_port,
      format:, authority_id: authority,
      key:
    )
  end

  sig do
    params(
      format: String,
      key: T.nilable(String),
      postcode: String,
      extra_params: T::Hash[Symbol, T.any(String, Integer)]
    ).returns(String)
  end
  def api_example_postcode_url(format:, key:, postcode: Rails.configuration.planningalerts_api_example_postcode, extra_params: {})
    T.unsafe(self).applications_url({ host: api_host, port: api_port, format:, postcode:, key: }.merge(extra_params))
  end

  sig do
    params(
      format: String,
      key: T.nilable(String),
      suburb: String,
      state: String,
      postcode: String
    ).returns(String)
  end
  def api_example_suburb_state_and_postcode_url(
    format:,
    key:,
    suburb: Rails.configuration.planningalerts_api_example_suburb,
    state: Rails.configuration.planningalerts_api_example_state,
    postcode: Rails.configuration.planningalerts_api_example_postcode
  )
    applications_url(
      host: api_host, port: api_port, format:, suburb:, state:, postcode:,
      key:
    )
  end

  sig do
    params(
      format: String,
      key: T.nilable(String),
      since_id: T.nilable(String)
    ).returns(String)
  end
  def api_example_all_url(
    format:,
    key:,
    since_id: nil
  )
    applications_url(
      host: api_host, port: api_port, format:, since_id:,
      key:
    )
  end

  sig do
    params(
      format: String,
      key: T.nilable(String),
      date_scraped: String
    ).returns(String)
  end
  def api_example_date_scraped_url(
    format:,
    key:,
    date_scraped:
  )
    applications_url(
      host: api_host, port: api_port, format:, date_scraped:,
      key:
    )
  end

  sig { params(format: String, key: T.nilable(String)).returns(String) }
  def api_example_latlong_url_html(format:, key:)
    t = api_example_latlong_url(format:, key: key || "44", lat: "11", lng: "22", radius: "33")
    t = label_query_value(t, "lat", "11", "[latitude]")
    t = label_query_value(t, "lng", "22", "[longitude]")
    t = label_query_value(t, "radius", "33", "[distance_in_metres]")
    t = label_query_value(t, "key", "44", "[key]") if key.nil?
    htmlify(t)
  end

  sig { params(format: String, key: T.nilable(String)).returns(String) }
  def api_example_area_url_html(format:, key:)
    t = api_example_area_url(format:, key: key || "33", bottom_left_lat: "11", bottom_left_lng: "22", top_right_lat: "11", top_right_lng: "22")
    t = label_query_value(t, "bottom_left_lat", "11", "[latitude]")
    t = label_query_value(t, "bottom_left_lng", "22", "[longitude]")
    t = label_query_value(t, "top_right_lat", "11", "[latitude]")
    t = label_query_value(t, "top_right_lng", "22", "[longitude]")
    t = label_query_value(t, "key", "33", "[key]") if key.nil?
    htmlify(t)
  end

  sig { params(format: String, key: T.nilable(String)).returns(String) }
  def api_example_authority_url_html(format:, key:)
    t = api_example_authority_url(format:, key: key || "22", authority: "11")
    t = t.sub("/authorities/11/", "/authorities/[name]/")
    t = label_query_value(t, "key", "22", "[key]") if key.nil?
    htmlify(t)
  end

  sig do
    params(
      format: String,
      key: T.nilable(String),
      postcode: T.nilable(String),
      extra_params: T::Hash[Symbol, T.any(String, Integer)]
    ).returns(String)
  end
  def api_example_postcode_url_html(format:, key:, postcode: nil, extra_params: {})
    t = api_example_postcode_url(format:, key: key || "22", postcode: postcode || "11", extra_params:)
    t = label_query_value(t, "postcode", "11", "[postcode]")
    t = label_query_value(t, "key", "22", "[key]") if key.nil?
    htmlify(t)
  end

  sig { params(format: String, key: T.nilable(String)).returns(String) }
  def api_example_suburb_state_and_postcode_url_html(format:, key:)
    t = api_example_suburb_state_and_postcode_url(format:, key: key || "44", suburb: "11", state: "22", postcode: "33")
    t = label_query_value(t, "suburb", "11", "[suburb]")
    t = label_query_value(t, "state", "22", "[state]")
    t = label_query_value(t, "postcode", "33", "[postcode]")
    t = label_query_value(t, "key", "44", "[key]") if key.nil?
    htmlify(t)
  end

  sig { params(format: String, key: T.nilable(String)).returns(String) }
  def api_example_all_url_html(format:, key:)
    t = api_example_all_url(format:, key: key || "22", since_id: "11")
    t = label_query_value(t, "since_id", "11", "[since_id]")
    t = label_query_value(t, "key", "22", "[key]") if key.nil?
    htmlify(t)
  end

  sig { params(format: String, key: T.nilable(String)).returns(String) }
  def api_example_date_scraped_url_html(format:, key:)
    t = api_example_date_scraped_url(format:, key: key || "22", date_scraped: "11")
    t = label_query_value(t, "date_scraped", "11", "[date_scraped]")
    t = label_query_value(t, "key", "22", "[key]") if key.nil?
    htmlify(t)
  end

  sig { params(format: String, key: T.nilable(String), extra_params: T::Hash[Symbol, T.any(String, Integer)]).returns(String) }
  def api_example_authorities_url(format:, key:, extra_params: {})
    T.unsafe(self).authorities_url({ host: api_host, port: api_port, format:, key: }.merge(extra_params))
  end

  sig { params(format: String, key: T.nilable(String), extra_params: T::Hash[Symbol, T.any(String, Integer)]).returns(String) }
  def api_example_authorities_url_html(format:, key:, extra_params: {})
    t = api_example_authorities_url(format:, key: key || "22", extra_params:)
    t = label_query_value(t, "key", "22", "[key]") if key.nil?
    htmlify(t)
  end
end

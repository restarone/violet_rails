require 'test_helper'

class GeocoderTest < Minitest::Test
  def test_ip_addresses_and_addresses_use_local_results
    assert_equal :test, Geocoder.config.ip_lookup
    assert_equal :test, Geocoder.config.lookup
    assert_nil Geocoder.config.cache

    assert_empty Geocoder.search('203.0.113.88')
    assert_empty Geocoder.search('Violet Rails geocoding fixture')
  end
end

if Rails.env.test?
  Geocoder.configure(lookup: :test, ip_lookup: :test, cache: nil)
  Geocoder::Lookup::Test.set_default_stub([])
else
  Geocoder.configure(
    # IP address geocoding service (default :ipinfo_io)
    ip_lookup: :ipapi_com,
    # https://github.com/alexreisner/geocoder#caching
    cache: Redis.new
  )
end

require 'buildsystems/ruby'

class Ruby_openssl < RUBY
  description 'Openssl for ruby provides access to ssl/tls and general-purpose cryptography based on the openssl library.'
  homepage 'https://github.com/ruby/openssl'
  version "4.1.0-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '0732bb18041227528e0271dc9abc4712cd768fe8fead4d8a8559bc6ed6643705',
     armv7l: '0732bb18041227528e0271dc9abc4712cd768fe8fead4d8a8559bc6ed6643705',
       i686: 'f913b932f3c0cd7b85f0e4ce5a96f9db49489fdd1f004279061065e0bd47a670',
     x86_64: 'c2736eee8624e510ce9152b3f857899ba915159b8266f7fd4ad1fd73b8d4ff58'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

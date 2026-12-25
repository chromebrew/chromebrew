require 'buildsystems/ruby'

class Ruby_nokogiri < RUBY
  description 'Nokogiri (鋸) makes it easy and painless to work with XML and HTML from Ruby.'
  homepage 'https://nokogiri.org'
  version "1.19.8-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '3b71948ba853a83b47e6199d32e784572068992af1d233a3a049ab1e4463bea0',
     armv7l: '3b71948ba853a83b47e6199d32e784572068992af1d233a3a049ab1e4463bea0',
       i686: 'd51a0c2701c01fcfd43edcee006245be1360ab5f62bcc55839ab19f459fa6e08',
     x86_64: 'd3c791c9ee59a3e449af9fe5fee940781b95fd61f279716d23e72f931adf1250'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby_mini_portile2' # R
  depends_on 'ruby_racc' # R
  depends_on 'xzutils' => :library
  depends_on 'zlib' => :library

  conflicts_ok
  gem_compile_needed
end

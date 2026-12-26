require 'buildsystems/ruby'

class Ruby_nokogiri < RUBY
  description 'Nokogiri (鋸) makes it easy and painless to work with XML and HTML from Ruby.'
  homepage 'https://nokogiri.org'
  version "1.20.0-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'f1dd39203983535c2766da0543bbf5b73fa6fba5c7604050fdca8bca88f38b96',
     armv7l: 'f1dd39203983535c2766da0543bbf5b73fa6fba5c7604050fdca8bca88f38b96',
       i686: '91d6c915967f6ad66dde3dd11aa192dbd5119268d5e71497987c315a4817b8e0',
     x86_64: '122f84f5311f383d8649b1cb2c8dadae1bfb1f1d63529226cd95985b85855fa4'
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

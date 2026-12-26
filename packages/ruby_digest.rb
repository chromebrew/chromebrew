require 'buildsystems/ruby'

class Ruby_digest < RUBY
  description 'Provides a framework for message digest libraries.'
  homepage 'https://github.com/ruby/digest'
  version "3.3.1-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '8d3e5970475a598ce62a8507a831fb43a8b3607b445bdf99d16f9b9640e8710f',
     armv7l: '8d3e5970475a598ce62a8507a831fb43a8b3607b445bdf99d16f9b9640e8710f',
       i686: '4143ea3d6cea27ac041c2bae0cd3470e7800f53fe38da42cd63d4ec13debb1cf',
     x86_64: '45e65d5595763c29ddddef6cfb38b56352fea9acd3502b3227f87503cbbeccc4'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

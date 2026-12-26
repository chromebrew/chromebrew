require 'buildsystems/ruby'

class Ruby_cgi < RUBY
  description 'Support for the common gateway interface protocol.'
  homepage 'https://github.com/ruby/cgi'
  version "0.5.2-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '41388af3c9323c142feb0056b0b37e178891c6f6622336ce319de18aa905065e',
     armv7l: '41388af3c9323c142feb0056b0b37e178891c6f6622336ce319de18aa905065e',
       i686: '6025a998ee54a8545cb9e0af29daca08c4bdc6fd64a363bdb52774e9d79c628d',
     x86_64: '72f6e6caa4200cd39a5fb45e0145040a13ac0d3b7209f3a62a10418026a166b5'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

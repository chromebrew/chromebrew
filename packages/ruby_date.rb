require 'buildsystems/ruby'

class Ruby_date < RUBY
  description 'A subclass of object includes comparable module for handling dates.'
  homepage 'https://github.com/ruby/date'
  version "3.7.1-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '86ab2a20e5c6b421014a577c016d2083fa609049d075a40252d04307b9b1100c',
     armv7l: '86ab2a20e5c6b421014a577c016d2083fa609049d075a40252d04307b9b1100c',
       i686: '730ba7c22e220d8ce09bbd1f285d017e63fd4acdfc42b68c02d508d87580f463',
     x86_64: '4ce645617ed506876405ea579b212c08bcaae04b823cc27af99056e48ad9f03d'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
  no_source_build
end

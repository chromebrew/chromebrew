require 'buildsystems/ruby'

class Ruby_debug < RUBY
  description 'The debug library provides debugging functionality to Ruby (MRI) 2.7 and later.'
  homepage 'https://github.com/ruby/debug'
  version "1.13.3-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '1f2ab9c14e864dd557e85f52dd37b6fc143297fcd59a231e542f0a77cd2e5137',
     armv7l: '1f2ab9c14e864dd557e85f52dd37b6fc143297fcd59a231e542f0a77cd2e5137',
       i686: '98110b6e018613f62e926adc2181535639d0d7315ab21ce758489719a5a854c5',
     x86_64: 'aeef83f6d332f123bd17eae18293cd22321fbceafa19b04408b3cb93489c5f62'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby_irb' # R
  depends_on 'ruby_reline' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end

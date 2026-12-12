require 'buildsystems/ruby'

class Ruby_date < RUBY
  description 'A subclass of object includes comparable module for handling dates.'
  homepage 'https://github.com/ruby/date'
  version "3.7.0-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'af3b1f9294f18c3c11e2d1c450c800ad9bb1293376962cbf779e9569c3561c23',
     armv7l: 'af3b1f9294f18c3c11e2d1c450c800ad9bb1293376962cbf779e9569c3561c23',
       i686: 'bd7d28b3943e8c71ea4696c8160d00f1731d51ea54e43716f735e977eeb94d64',
     x86_64: '572e8ddf418d33b83e374acf3dafcecebb720bbd997a70bb0497f7220345668a'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
  no_source_build
end

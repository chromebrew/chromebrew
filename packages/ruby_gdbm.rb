require 'buildsystems/ruby'

class Ruby_gdbm < RUBY
  description 'Ruby extension for GNU dbm.'
  homepage 'https://github.com/ruby/gdbm'
  version "2.1.1-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'cdbb3541cc9f166fc827bcd144f3a4a6af6ae742cc08be4b650e0ab82e031249',
     armv7l: 'cdbb3541cc9f166fc827bcd144f3a4a6af6ae742cc08be4b650e0ab82e031249',
       i686: 'd2b8a3b4cfb4ccb1e996a14b286ed7f026f984da3ab410805b10141440bc94c8',
     x86_64: 'd2d9a48f6e04061dae1a9a0df93c04a062e72d7e3b08f19422b8b9982de980b9'
  })

  depends_on 'gdbm' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

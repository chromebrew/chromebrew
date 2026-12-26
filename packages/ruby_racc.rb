require 'buildsystems/ruby'

class Ruby_racc < RUBY
  description 'Racc is a LALR(1) parser generator.'
  homepage 'https://github.com/ruby/racc'
  version "1.8.1-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'e2d46f1e8c4512950315ea22668d9d9c5c12eadc555680d5f19ac77196a6dda1',
     armv7l: 'e2d46f1e8c4512950315ea22668d9d9c5c12eadc555680d5f19ac77196a6dda1',
       i686: '125308dc3755432dc34571a23790fed0556712fca2dff41c251dc39c39cf12f6',
     x86_64: 'e37bffeb155b4d8cf1a14ee85feb59840a3013d6fa338b2387469d1ba75c8e91'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

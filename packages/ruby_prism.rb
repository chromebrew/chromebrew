require 'buildsystems/ruby'

class Ruby_prism < RUBY
  description 'Prism is a parser for the Ruby programming language.'
  homepage 'https://github.com/ruby/prism'
  version "2.3.0-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '15f2245a356130fc37204e48dc52d4dfe9c6596dd51e1ffc6a05d2debd2f6df7',
     armv7l: '15f2245a356130fc37204e48dc52d4dfe9c6596dd51e1ffc6a05d2debd2f6df7',
       i686: 'bf16279189780c415839fe85ac3fb7f3724315dd10b5241917e15ee29a4e2bba',
     x86_64: 'b5d8348037e5031b38f3d1e88ee697feaa165466b3424ece2e0bc63b069204e4'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

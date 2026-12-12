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
    aarch64: '0d78a9dc3955181b466cb90a13776e53f8749d577a568a1b56c267a25e685f44',
     armv7l: '0d78a9dc3955181b466cb90a13776e53f8749d577a568a1b56c267a25e685f44',
       i686: '243fa108b80805714d369b9112e4f570352af2e7fa937322c437faac6080da7b',
     x86_64: 'ae903345181d2bb10675e9b8cb534e33f1608621b8d3988a5e1dc71b8ed4ad7c'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

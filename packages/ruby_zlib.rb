require 'buildsystems/ruby'

class Ruby_zlib < RUBY
  description 'Ruby interface for the zlib compression/decompression library.'
  homepage 'https://github.com/ruby/zlib'
  version "3.3.3-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'b050b6e7a6a5669a2c44d4387d4d916d4b1ce55b73d5022d301fc1886ff0d7a5',
     armv7l: 'b050b6e7a6a5669a2c44d4387d4d916d4b1ce55b73d5022d301fc1886ff0d7a5',
       i686: 'd854c4cbbfc833efac3c118ad5d6033e162efd93d93eee2bb57b555f0330dedd',
     x86_64: 'c323b84a6b254612b47fb4812441f17dc232917bcd24821bed6539cf55368068'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical
  depends_on 'zlib' => :library

  conflicts_ok
  gem_compile_needed
end

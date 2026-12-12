require 'buildsystems/ruby'

class Ruby_zlib < RUBY
  description 'Ruby interface for the zlib compression/decompression library.'
  homepage 'https://github.com/ruby/zlib'
  version "3.3.1-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '595b1031c0b80489eaac99b103753b097b4469d9dbfa881c4326a6f9aa2967bd',
     armv7l: '595b1031c0b80489eaac99b103753b097b4469d9dbfa881c4326a6f9aa2967bd',
       i686: 'b889944009baa64cd7bd62b2b476d14f4514c1fbfb21e0fcc8df008e6f547d08',
     x86_64: '6ef896a8c6543ce20bd6e9b8b20d9b0e2cebba0833ddff4783a15b3bc02c8dd6'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'zlib' => :library

  conflicts_ok
  gem_compile_needed
end

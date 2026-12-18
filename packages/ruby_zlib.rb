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
    aarch64: '2d7c16bc9796dde066488c67f526f7070042ee90943002bafedcf81a5ae4b53a',
     armv7l: '2d7c16bc9796dde066488c67f526f7070042ee90943002bafedcf81a5ae4b53a',
       i686: 'c4eb73056d16aa412b3d94a29de9190e880222d44daac7b28a354a33b56a76ec',
     x86_64: '6ff4f5e44111d031b8dc47e4e341e2f430692affa538dfdaca246123657d5713'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'zlib' => :library

  conflicts_ok
  gem_compile_needed
end

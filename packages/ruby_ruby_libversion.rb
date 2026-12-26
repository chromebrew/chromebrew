require 'buildsystems/ruby'

class Ruby_ruby_libversion < RUBY
  description 'Ruby bindings for libversion.'
  homepage 'https://github.com/Zopolis4/ruby-libversion'
  version "1.1.0-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '06d281c4a7b4855a38a0a7685ed804059c9119c41ecc9eff26fa1783b2965288',
     armv7l: '06d281c4a7b4855a38a0a7685ed804059c9119c41ecc9eff26fa1783b2965288',
       i686: '252ae7846c51bfdaf591647d9fc10398e7d4ca261c8aac0794ece4a0380b556b',
     x86_64: '5192c0d2e53e9baa791b1e5905919b97006f0799d185b6dd1a79e329872018d4'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libversion' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical
  gem_compile_needed
end

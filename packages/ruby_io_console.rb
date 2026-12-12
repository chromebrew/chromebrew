require 'buildsystems/ruby'

class Ruby_io_console < RUBY
  description 'add console capabilities to IO instances.'
  homepage 'https://github.com/ruby/io-console'
  version "0.9.6-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'd2e2254950e7800c92a1afa6fb4497b477bd7186eacc45a649ba64926b42d0a5',
     armv7l: 'd2e2254950e7800c92a1afa6fb4497b477bd7186eacc45a649ba64926b42d0a5',
       i686: '6c18ba2c0ca457e8ff722e254922cec22d91b0e699179230039bf2a9f16167b0',
     x86_64: '5d4ccfe906ce50c27c56c9b0f8583dc9a981c2a7ae62a7ce6b439a8b3b0934f4'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

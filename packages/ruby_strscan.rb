require 'buildsystems/ruby'

class Ruby_strscan < RUBY
  description 'Provides lexical scanning operations on a String.'
  homepage 'https://github.com/ruby/strscan'
  version "3.1.9-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'b700f3f6fe5ba91033fdd5856081dc581a2dd9337681ddfff7618ed5e7ff0ff7',
     armv7l: 'b700f3f6fe5ba91033fdd5856081dc581a2dd9337681ddfff7618ed5e7ff0ff7',
       i686: '665fc174cd47f143d7d36f57f9177f0850455d14b943d4865440358cb0a4ceaa',
     x86_64: '9ecb3b35008b5a64a1015c48b37550606db9ff62ac1e976605e0b5bb089dde47'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
  no_source_build
end

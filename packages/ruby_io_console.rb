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
    aarch64: '73755c252216999d6fd59bf8d91b9bb430cfc170610428aaa1060e2d3c0bef17',
     armv7l: '73755c252216999d6fd59bf8d91b9bb430cfc170610428aaa1060e2d3c0bef17',
       i686: '9fc2be577b3641d2aabb626d5bd687c1278212ecaadefb0d883e4e83f9f181f4',
     x86_64: '02148eaa24758a6a4ad94304acf3f8dc2434ae4e0bbcc7d71f473450fb1e620e'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

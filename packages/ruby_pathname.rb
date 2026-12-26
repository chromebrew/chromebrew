require 'buildsystems/ruby'

class Ruby_pathname < RUBY
  description 'Representation of the name of a file or directory on the filesystem.'
  homepage 'https://github.com/ruby/pathname'
  version "0.5.0-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '8e576e92079eabe1255c3b6f668ccb5d26ad788ccdbc51d853e43cf12cf465db',
     armv7l: '8e576e92079eabe1255c3b6f668ccb5d26ad788ccdbc51d853e43cf12cf465db',
       i686: 'a6456fcd1b6072b46fb8c26a06a4103ae525312d8bb64c7d86ae29ffca385304',
     x86_64: '8af3551b399da4a94f77f382085cb199d63ea23a2789dfac8cfe1075da81dfeb'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

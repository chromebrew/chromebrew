require 'buildsystems/ruby'

class Ruby_psych < RUBY
  description '| psych is a yaml parser and emitter.'
  homepage 'https://github.com/ruby/psych'
  version "5.5.2-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '2d1f5ec5b33d9fb99c84190a175aae1a79325eab21d787f9603718a91e26e322',
     armv7l: '2d1f5ec5b33d9fb99c84190a175aae1a79325eab21d787f9603718a91e26e322',
       i686: '5bf62f7ebf99fc45b85862b609d0b1bf2aa64de67ce0c866510f1c3c4a5b39f4',
     x86_64: '1b9cb583e7318ea9efb3d343228f988b4fe58e84fa4ef171ce3c101b3a71959b'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libyaml' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby_stringio' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end

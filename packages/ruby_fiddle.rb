require 'buildsystems/ruby'

class Ruby_fiddle < RUBY
  description 'A libffi wrapper for ruby.'
  homepage 'https://github.com/ruby/fiddle'
  version "1.1.9-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'aa0ff24347e49d2f2dbc053aea5bb83fe830d0f4c6fe49a7b1c2f2ddda9fbef3',
     armv7l: 'aa0ff24347e49d2f2dbc053aea5bb83fe830d0f4c6fe49a7b1c2f2ddda9fbef3',
       i686: '1cc496428f53ca38af344af92dd9b716cc370e059ea43f4ef32e7fb1bf0f41de',
     x86_64: 'ce85fb365c2f98b1f5b9ae600a37eaf96d1bc7c6fae7f2c94ccc1859da375837'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libffi' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

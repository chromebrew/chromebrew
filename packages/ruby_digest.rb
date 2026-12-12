require 'buildsystems/ruby'

class Ruby_digest < RUBY
  description 'Provides a framework for message digest libraries.'
  homepage 'https://github.com/ruby/digest'
  version "3.3.1-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '99095e5a28faa9e979ae632e1abfaf901fb1146a2def8426310e6e86d920c882',
     armv7l: '99095e5a28faa9e979ae632e1abfaf901fb1146a2def8426310e6e86d920c882',
       i686: 'de5ec7232e279373a42e295ff4843e64c689ff5dfd94900538b0497fbc7ef8a8',
     x86_64: '06197a73b718d44101ecfaf2a04a474a272a023e8cbd27015fbab465674645d8'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

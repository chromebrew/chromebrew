require 'buildsystems/ruby'

class Ruby_stringio < RUBY
  description 'Pseudo `io` class from/to `string`.'
  homepage 'https://github.com/ruby/stringio'
  version "3.2.1-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '783454f45af408bb01f6cac60d3266a8a41578a5a034b4fa242f8e186dc585af',
     armv7l: '783454f45af408bb01f6cac60d3266a8a41578a5a034b4fa242f8e186dc585af',
       i686: '7fcad1a13b74250e803833fa19fd6593d6ab442b394c08ae10ce40286e8a1e5a',
     x86_64: '4cfab5cc253a28157049eef4534e7b39f45e4b71046ae3584990e66e32f5fdeb'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

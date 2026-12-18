require 'buildsystems/ruby'

class Ruby_date < RUBY
  description 'A subclass of object includes comparable module for handling dates.'
  homepage 'https://github.com/ruby/date'
  version "3.7.1-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '17d482d125ad379b1cecd71b69c6aaf4f9fd18ae5f38a7250600ac7be93783fa',
     armv7l: '17d482d125ad379b1cecd71b69c6aaf4f9fd18ae5f38a7250600ac7be93783fa',
       i686: 'e0d5da98768b0f6529477ae4a242e48a00b1dbeb1cd486af88532dd353f9847e',
     x86_64: '8c4854a9b878726115f1948837d2304ca8df24e49c138c0eea6862c1f3c9fb64'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
  no_source_build
end

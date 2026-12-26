require 'buildsystems/ruby'

class Ruby_nkf < RUBY
  description 'Ruby extension for Network Kanji Filter'
  homepage 'https://github.com/ruby/nkf'
  version "0.3.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '615ba9e0e5d5c62ba4320a21ccd06b3546f95e656aea33ad107ef74764123907',
     armv7l: '615ba9e0e5d5c62ba4320a21ccd06b3546f95e656aea33ad107ef74764123907',
       i686: 'bb6e5065b2b1fe481976779591de42f67f448c6dba9c57f2959bc984f2cfd01c',
     x86_64: '3d8c47616b1fa419cdc0f280611c3bb073039458a8f566d674321a10e92b8dee'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

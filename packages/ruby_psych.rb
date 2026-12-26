require 'buildsystems/ruby'

class Ruby_psych < RUBY
  description '| psych is a yaml parser and emitter.'
  homepage 'https://github.com/ruby/psych'
  version "5.5.5-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '58dca1d55e680dc7a8bde79a743192e9a5724528d6f09a8c985b124c9a4ca9fb',
     armv7l: '58dca1d55e680dc7a8bde79a743192e9a5724528d6f09a8c985b124c9a4ca9fb',
       i686: '9326477a45f49042dfd7897ed0544b4da4cbb09a73820d61d8667042a17bbefa',
     x86_64: 'b3efd041693c23692edbcebf40e8e7dbbf487ff933fbeaa9587c167ad9630d1f'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libyaml' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical
  depends_on 'ruby_stringio' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end

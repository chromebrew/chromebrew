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
    aarch64: '5732a43cdbcbbb2d9ca03b2d23612c41979c02e82a77dc3d23195bdc71460140',
     armv7l: '5732a43cdbcbbb2d9ca03b2d23612c41979c02e82a77dc3d23195bdc71460140',
       i686: '917375bb967cbd22a568dacba07b0c9868ebe0a668e7fd4988f6e06492a9bdd4',
     x86_64: 'c28815e7f80afddd59042e446aa5bc52451e2eacb2e1ceaeed430b5e6e2bb56f'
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

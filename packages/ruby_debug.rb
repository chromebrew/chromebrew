require 'buildsystems/ruby'

class Ruby_debug < RUBY
  description 'The debug library provides debugging functionality to Ruby (MRI) 2.7 and later.'
  homepage 'https://github.com/ruby/debug'
  version "1.13.2-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'f1acaa811c6b8c6a04fc0ab95c26b037720048424af3c530fda4aa2d92d1e2c4',
     armv7l: 'f1acaa811c6b8c6a04fc0ab95c26b037720048424af3c530fda4aa2d92d1e2c4',
       i686: 'f7fdc05de359911aef5d5902b22d0bbfde4d1b403eee71ada91bbcfe339564f2',
     x86_64: '6bce5eb8530d972bbfd7b74320e39d9e3cf50a30ba193587aa10ef06c85f39d7'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby_irb' # R
  depends_on 'ruby_reline' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end

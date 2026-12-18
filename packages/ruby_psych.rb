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
    aarch64: '7c00fd4c91f35acd468fedbb8885e29e9a201ae19ce7c17c3cdd5e9ea744d1a9',
     armv7l: '7c00fd4c91f35acd468fedbb8885e29e9a201ae19ce7c17c3cdd5e9ea744d1a9',
       i686: '069b7e2f3f7659bd43fc1110ae9f40f6f5308b1f0cf67fd72ef5b1815554600f',
     x86_64: 'd0bfe538e90b4945116ced1dd2e92a7f813dfad1cfeac9d58b4c4960a06a8de4'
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

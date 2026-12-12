require 'buildsystems/ruby'

class Ruby_psych < RUBY
  description '| psych is a yaml parser and emitter.'
  homepage 'https://github.com/ruby/psych'
  version "5.5.3-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '90340364ef920f76d30f99089720b1d6d4874e6f80292cfdd022a98cde064ff1',
     armv7l: '90340364ef920f76d30f99089720b1d6d4874e6f80292cfdd022a98cde064ff1',
       i686: '9929992dfa11cfe89e6da00741d64e298b4ff731fa4b64ad19a7e37b3a1dcfbb',
     x86_64: '41139c27ae65437b0c5aa62264f24dcfe90b03e1d7dfd3a0bd3abcedb65673e7'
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

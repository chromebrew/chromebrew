require 'buildsystems/ruby'

class Ruby_rbs < RUBY
  description 'RBS is the language for type signatures for Ruby and standard library definitions.'
  homepage 'https://github.com/ruby/rbs'
  version "4.4.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'b5d3972c9c30fae4554dd8682d511ddd46bf25e483b545e9672ed20b4b8204b5',
     armv7l: 'b5d3972c9c30fae4554dd8682d511ddd46bf25e483b545e9672ed20b4b8204b5',
       i686: '0e3a291177acd20f8883b8d8dbb9da23f1812ac5f7ed543cfca9c6c4ba7ec8b2',
     x86_64: 'd03d63c36480a74bc7f62fac9755b84f144d0765b21199e1bcfca0ded80db5cc'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby_logger' # R
  depends_on 'ruby_tsort' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end

require 'buildsystems/ruby'

class Ruby_debug < RUBY
  description 'The debug library provides debugging functionality to Ruby (MRI) 2.7 and later.'
  homepage 'https://github.com/ruby/debug'
  version "1.13.3-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'd0288de847f24350d136954901baf0ef321a58beed8f8fda56c7eaacc2cc91d3',
     armv7l: 'd0288de847f24350d136954901baf0ef321a58beed8f8fda56c7eaacc2cc91d3',
       i686: '6efba15b4c7c3ab254f1029ae88b974e4355590078d54cfe93f299ffdbe2d839',
     x86_64: 'd35cd643a19d17dd20e662b6f5acb11741a3430ca5089490965e2c7f61dd2b71'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical
  depends_on 'ruby_irb' # R
  depends_on 'ruby_reline' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end

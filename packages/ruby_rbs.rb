require 'buildsystems/ruby'

class Ruby_rbs < RUBY
  description 'RBS is the language for type signatures for Ruby and standard library definitions.'
  homepage 'https://github.com/ruby/rbs'
  version "4.4.1-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '1c31415c8565553b6d07dea745cba2d47f1e8177b0ecc13da114967b89048dbe',
     armv7l: '1c31415c8565553b6d07dea745cba2d47f1e8177b0ecc13da114967b89048dbe',
       i686: '6c7b58c9889f87a1e854a63b2e449ab40d16db03f5bb0fcd2f3680b715e39a38',
     x86_64: '5428ee36ba7a097002dd393d3b86a5c920de71a9388c7286e02dd5b7385ed820'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical
  depends_on 'ruby_logger' # R
  depends_on 'ruby_tsort' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end

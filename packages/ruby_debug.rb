require 'buildsystems/ruby'

class Ruby_debug < RUBY
  description 'The debug library provides debugging functionality to Ruby (MRI) 2.7 and later.'
  homepage 'https://github.com/ruby/debug'
  version "1.13.0-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '9fda3b21d6d6b1bd67e812e682c8b8f8d0d1b84fc3887c7935f9ac03472ec749',
     armv7l: '9fda3b21d6d6b1bd67e812e682c8b8f8d0d1b84fc3887c7935f9ac03472ec749',
       i686: '3c0baaf6e689449f83416f7ffdb1619816f0ac1cd1c4343aa73a1fe4f4742d2f',
     x86_64: '708c8914b557570bfe326cee7927199d376319456fa87c74351fed6f2fc5baeb'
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

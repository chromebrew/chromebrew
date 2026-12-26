require 'buildsystems/ruby'

class Ruby_erb < RUBY
  description 'An easy to use but powerful templating system for Ruby.'
  homepage 'https://github.com/ruby/erb'
  version "6.1.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '9c220592ec61fd65b9ed262b15edadee5cfa21b4764717974e30cab34fe33c54',
     armv7l: '9c220592ec61fd65b9ed262b15edadee5cfa21b4764717974e30cab34fe33c54',
       i686: 'c14e37722a6a2085d685a5d4d419ec6ff528889058272674a91bd33347332e45',
     x86_64: '7f52e9718f15a7c6dae3d1a0985614f4b7ca6b02e8c03bec41a8843d3dab299d'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical
  depends_on 'ruby_cgi' # R

  conflicts_ok
  gem_compile_needed
end

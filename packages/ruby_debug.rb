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
    aarch64: '0200d721aa8de313f9ad59414eed3d8ff2a00b2ce86435e943328f174cef3bde',
     armv7l: '0200d721aa8de313f9ad59414eed3d8ff2a00b2ce86435e943328f174cef3bde',
       i686: '6fd069fed8b83aac56b096ef3f48d201494499639920ec4bbd633b6537fcb080',
     x86_64: '5e2d58af24a9f763a81bc8899fb59f83ba8fab1fd3adef5b3570f05b39f15d29'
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

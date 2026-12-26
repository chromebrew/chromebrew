require 'buildsystems/ruby'

class Ruby_fiddle < RUBY
  description 'A libffi wrapper for ruby.'
  homepage 'https://github.com/ruby/fiddle'
  version "1.1.9-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '0f2b02978e558adc8f74b9856e5465065ec8f300f3858ae67592c7f8469b461e',
     armv7l: '0f2b02978e558adc8f74b9856e5465065ec8f300f3858ae67592c7f8469b461e',
       i686: '526e8c3ac60360dadcd6c27edf4c635b2778874f997127849fbc78ce1f4e0563',
     x86_64: 'f106c6acc4ac042fc583dc735d768f8eee9a942962d38d7ec05e7f875fc20f8c'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libffi' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

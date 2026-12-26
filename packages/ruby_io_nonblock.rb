require 'buildsystems/ruby'

class Ruby_io_nonblock < RUBY
  description 'Enables non-blocking mode with io class.'
  homepage 'https://github.com/ruby/io-nonblock'
  version "0.3.2-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '3e828c04a3fdac91633d4084ff7de607907d7954961dec5848b1f3a418ddd470',
     armv7l: '3e828c04a3fdac91633d4084ff7de607907d7954961dec5848b1f3a418ddd470',
       i686: '56d3042d7e38ab1a449b8ef3101cbe85e3241f86d4673810e57723c328e80ece',
     x86_64: '7f6bedd02e5a5d000d0756e198afefe9c7d72c0287db79423e2be568adb0e743'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

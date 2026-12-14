require 'buildsystems/ruby'

class Ruby_bigdecimal < RUBY
  description 'This library provides arbitrary-precision decimal floating-point number class.'
  homepage 'https://github.com/ruby/bigdecimal'
  version "4.1.4-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'df6a64d38c2c889f2bcbb7354a71bc92f9ad46ed92d9f52614522751c1d080e5',
     armv7l: 'df6a64d38c2c889f2bcbb7354a71bc92f9ad46ed92d9f52614522751c1d080e5',
       i686: '6f85871b34265a82e1ccdf8848140f1eece56d499d23523c063841ee7b2c4b3c',
     x86_64: '36215cc22dd2b5f8903c79977fa17aa6a95fff10d1a4678dd5d22cb3bbd25499'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

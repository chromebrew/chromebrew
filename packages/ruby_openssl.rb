require 'buildsystems/ruby'

class Ruby_openssl < RUBY
  description 'Openssl for ruby provides access to ssl/tls and general-purpose cryptography based on the openssl library.'
  homepage 'https://github.com/ruby/openssl'
  version "4.1.0-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '3392319d305c4d7597f927708bd2914008aed64e3b4ca56b4a122c405d2268d2',
     armv7l: '3392319d305c4d7597f927708bd2914008aed64e3b4ca56b4a122c405d2268d2',
       i686: 'e4dc8f828ccca1d89f65da942eb8c80be378b83850b761efdab7876cc888a436',
     x86_64: 'b93b802b89694c6b1543fd3c0baff73406e2c28d6ac16cbd15f36192695a0f05'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

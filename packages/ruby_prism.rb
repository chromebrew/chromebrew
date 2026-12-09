require 'buildsystems/ruby'

class Ruby_prism < RUBY
  description 'Prism is a parser for the Ruby programming language.'
  homepage 'https://github.com/ruby/prism'
  version "2.2.0-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '5d595c9fbbf4845f1c12e31ded9fc5a85ce2bff75bdbe3f3daadd1d67f5f2765',
     armv7l: '5d595c9fbbf4845f1c12e31ded9fc5a85ce2bff75bdbe3f3daadd1d67f5f2765',
       i686: '9fe6f2b7823743218b492266c5fca323c7049f8647e8ef0e3bca1fb6c24dde39',
     x86_64: 'c0826a751b001dce9e5e28e4a0f4a9d8b01d54fa92a29de6fec3f8aaf29c7f21'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

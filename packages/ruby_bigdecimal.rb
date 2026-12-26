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
    aarch64: '1a9e9c06bf7641349cfbb8635ecc9093af1c7532e26357120dacb9b24903af9f',
     armv7l: '1a9e9c06bf7641349cfbb8635ecc9093af1c7532e26357120dacb9b24903af9f',
       i686: 'c132fbbe629c1969764565ccb519fd50de396abaf215cdab725d122cbac3a965',
     x86_64: 'ea4d6cb881fb27c67b5c8f676bf902c6af60d81358ac7434a438f3ed5b2c1a90'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

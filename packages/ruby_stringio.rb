require 'buildsystems/ruby'

class Ruby_stringio < RUBY
  description 'Pseudo `io` class from/to `string`.'
  homepage 'https://github.com/ruby/stringio'
  version "3.2.3-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '2e024c2bd8bb02b35f95a87d0cdf5b1c70098eaa163fa58e7704cbc427e6cf00',
     armv7l: '2e024c2bd8bb02b35f95a87d0cdf5b1c70098eaa163fa58e7704cbc427e6cf00',
       i686: 'fc7e1afa677542e27305499dcd98cc303c8dcd4ef11475f195ef551141364039',
     x86_64: '209a77e1ba68236952920b3b53a294932e48f78c4202570c1c8a14d13afb5db3'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

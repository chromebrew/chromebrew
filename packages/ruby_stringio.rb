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
    aarch64: '33b89d759005eddacb58ec73cd522665c89c9e2feb70cdc48a69e390356a45ec',
     armv7l: '33b89d759005eddacb58ec73cd522665c89c9e2feb70cdc48a69e390356a45ec',
       i686: '3bc838e2795f7f63298a05a5a91ad0f7c487fb137ccd1a9c654cc5cb1ef873ad',
     x86_64: '31d7a76f0a4e359107b75a5d2936f4f13c5a371c32a0ebbfa25453d6d4dc1c0f'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

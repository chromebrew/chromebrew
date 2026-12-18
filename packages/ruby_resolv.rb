require 'buildsystems/ruby'

class Ruby_resolv < RUBY
  description 'Thread-aware dns resolver library in ruby.'
  homepage 'https://github.com/ruby/resolv'
  version "0.8.3-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '99866b406606d0c8d76469b8160fc2287fbd2ae1d5de1fff07cd120858aed0d7',
     armv7l: '99866b406606d0c8d76469b8160fc2287fbd2ae1d5de1fff07cd120858aed0d7',
       i686: '608cda8aceaf0677e6c6485d61b030f1aeba1938b5a8f9ea91465ea23a0e63db',
     x86_64: '2246c4c38682b2fdd49c6d46a007b66ab7b4a1a2e24160dc10f4341ac9e53ecd'
  })

  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

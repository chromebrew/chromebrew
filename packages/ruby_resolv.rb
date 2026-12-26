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
    aarch64: 'e14dd92b8c902bc0ca5d9367e72326b1ac694ed9cbc2d8d936f7cd3780f123f7',
     armv7l: 'e14dd92b8c902bc0ca5d9367e72326b1ac694ed9cbc2d8d936f7cd3780f123f7',
       i686: 'aa66c211c335c1ec57c60299c2c580718f29b3e6d0cee52867f002a9ea961bca',
     x86_64: '7296badcd1b76c777db7e85cfd8bd0238811ab99a0c9d0fc1a1ba7472c3da349'
  })

  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

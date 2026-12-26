require 'buildsystems/ruby'

class Ruby_fcntl < RUBY
  description 'Loads constants defined in the os fcntl.'
  homepage 'https://github.com/ruby/fcntl'
  version "1.3.0-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: '8a0523bd2d904d56572eeba6ad0af8b4676567dd3d3db531fb505d33d2433243',
     armv7l: '8a0523bd2d904d56572eeba6ad0af8b4676567dd3d3db531fb505d33d2433243',
       i686: '6023a43da50aa82f7fddb2c1b5e0469b1e24a1b51d8a4792fab64f5f207f374f',
     x86_64: 'e9412dfe54feb036c84d7d5103040b6889183049e14d420673caffd3667b04ad'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby' => :logical

  conflicts_ok
  gem_compile_needed
end

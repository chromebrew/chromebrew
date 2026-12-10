require 'buildsystems/ruby'

class Ruby_debug < RUBY
  description 'The debug library provides debugging functionality to Ruby (MRI) 2.7 and later.'
  homepage 'https://github.com/ruby/debug'
  version "1.11.2-#{CREW_RUBY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'dac159a23e0a767901ae6ecc59f30fae22e513212090915065501d018758724d',
     armv7l: 'dac159a23e0a767901ae6ecc59f30fae22e513212090915065501d018758724d',
       i686: 'd84a7d53e457f061fe62b9e393a504124403a2578f49b9e8e48b7d1e0536b4f9',
     x86_64: 'f12034920667733ed97b9cf535b4bb1c67adca4c3538a446e4261828c73ed065'
  })

  depends_on 'glibc' => :library
  depends_on 'ruby' => :library
  depends_on 'ruby_irb' # R
  depends_on 'ruby_reline' # R

  conflicts_ok
  gem_compile_needed
  no_source_build
end

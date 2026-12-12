require 'buildsystems/ruby'

class Ruby_json < RUBY
  description 'This is a JSON implementation as a Ruby extension in C.'
  homepage 'https://flori.github.io/json'
  version "3.3.0-#{CREW_RUBY_VER}"
  license 'Ruby'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'b22eb3350947393f0f90b88e437af8d3d0d55c6571820e706feb098f0498fcf4',
     armv7l: 'b22eb3350947393f0f90b88e437af8d3d0d55c6571820e706feb098f0498fcf4',
       i686: '9c915ae99a2d8e0318d0c5504f79be27e4e167e8179b37bd5115df0f989a6312',
     x86_64: '1e449e87e273b674068f6e1c8bf6b4094c9ebf5a2d2adb2248ad6342a9a7650b'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

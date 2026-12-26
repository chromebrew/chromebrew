require 'buildsystems/ruby'

class Ruby_byebug < RUBY
  description 'Byebug is a Ruby debugger.'
  homepage 'https://github.com/deivid-rodriguez/byebug'
  version "13.0.0-#{CREW_RUBY_VER}"
  license 'BSD-2-Clause'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'gem'

  binary_sha256({
    aarch64: 'a9360534e7f2e9b4e9799e5017388424a05a24160bb96e32df3ac780b99958de',
     armv7l: 'a9360534e7f2e9b4e9799e5017388424a05a24160bb96e32df3ac780b99958de',
       i686: '124b8698839256782bb405dcbd763e905ac336d1c4ebddeb03204511b7aab4c2',
     x86_64: '7b7d0b082b55c0c7f9d551f832800544f32912f1b84816a166fb602f0c7bcf48'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'ruby' => :library

  conflicts_ok
  gem_compile_needed
end

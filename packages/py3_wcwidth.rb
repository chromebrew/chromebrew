require 'buildsystems/pip'

class Py3_wcwidth < Pip
  description 'WCWidth measures the displayed width of unicode strings in a terminal.'
  homepage 'https://github.com/jquast/wcwidth/'
  version "0.9.6-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '536858f9a029348bc984d329bc61ab9962ff54b84bc026f906b704a739e48beb',
     armv7l: '536858f9a029348bc984d329bc61ab9962ff54b84bc026f906b704a739e48beb',
       i686: 'e559f4d86e2b2aca675f02a869bc3964fb2925cfbf569651419672f258d7dc52',
     x86_64: '0ff73a6b35069b459f4cb110e71c411ff401ae7bfa2fff2c269f27ac185a2a05'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end

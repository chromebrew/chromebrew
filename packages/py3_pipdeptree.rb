require 'buildsystems/pip'

class Py3_pipdeptree < Pip
  description 'Displays a dependency tree of the installed Python packages.'
  homepage 'https://github.com/naiquevin/pipdeptree/'
  version "4.2.20-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a33c11238af33b2635888c21b04211cee8a094846201c7abea9eb7cf9d80e0b6',
     armv7l: 'a33c11238af33b2635888c21b04211cee8a094846201c7abea9eb7cf9d80e0b6',
       i686: '604b2da384015994bcf9040a48cea9a403a47bee5907cd869e7b6cbd78584188',
     x86_64: '5af3392922aa6de283f2e3bcac45a9fd5b6393ff3ea805fad839e04cd53362c6'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :logical

  no_source_build
end

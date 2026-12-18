require 'buildsystems/pip'

class Py3_platformdirs < Pip
  description 'A small Python package for determining appropriate platform-specific dirs.'
  homepage 'https://pypi.org/project/platformdirs'
  version "4.16.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '59c8029431fb0a0cccd17405923f4a2c8307aa0393382e98558fe661f129fdec',
     armv7l: '59c8029431fb0a0cccd17405923f4a2c8307aa0393382e98558fe661f129fdec',
       i686: '09f371ec55fe5addaa811cf8ee7a422b8250b2980addb24a792d62505c02e08a',
     x86_64: 'f926e58049b7e91d34069c8df8bed4148cf1deb534d2cd9d2ea959d69c87c908'
  })

  depends_on 'python3' => :logical

  no_source_build
end

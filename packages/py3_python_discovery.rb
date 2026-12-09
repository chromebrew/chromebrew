require 'buildsystems/pip'

class Py3_python_discovery < Pip
  description 'Python interpreter discovery'
  homepage 'https://github.com/tox-dev/python-discovery'
  version "1.9.11-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '363e450d2d294237dde2f7a6e3741fa9c5e530f2dd41344c8b0d0f5e9dce7cbf',
     armv7l: '363e450d2d294237dde2f7a6e3741fa9c5e530f2dd41344c8b0d0f5e9dce7cbf',
       i686: '85c1e009fd9cc87d3b9b8fdb9dc9ecd01386f4c569deaae2e14c056726755861',
     x86_64: 'ec93f3f04590dd5cbf19e084c7c6c93d0776ebb56ceca192b1e5da172f3e36ea'
  })

  depends_on 'python3' => :logical

  no_source_build
end

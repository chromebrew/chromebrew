require 'buildsystems/pip'

class Py3_nuitka < Pip
  description 'Nuitka is a Python to binary compiler written in Python. You feed it your Python app, it does a lot of clever things, and spits out an executable or extension module.'
  homepage 'https://nuitka.net/'
  version "4.4.4-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '220618e1ff2e07b64134c5e363013d313827836c99edd6c7b51342e5384e910f',
     armv7l: '220618e1ff2e07b64134c5e363013d313827836c99edd6c7b51342e5384e910f',
       i686: '083805d89f33d84d1bf6adca11ad103bc7eec8ff1b01c22ac914f0a5cf863924',
     x86_64: '5dae7835653c295c6e72f3f1bd8f9e0ba71890fbddb922b2e1601325f9bbf66c'
  })

  depends_on 'python3' => :logical

  no_source_build
end

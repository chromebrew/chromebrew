require 'buildsystems/pip'

class Py3_virtualenv < Pip
  description 'Virtualenv is a Virtual Environment builder for Python.'
  homepage 'https://virtualenv.pypa.io/'
  version "21.17.5-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0599892c73f7cd4f889dbf53462b724220cf567e7ed0bc8b9bc026f5d1c4c8e2',
     armv7l: '0599892c73f7cd4f889dbf53462b724220cf567e7ed0bc8b9bc026f5d1c4c8e2',
       i686: '283553344c79a2538ecc9e063c889cbba743f23bbe95d7f3dac7d72277cb2057',
     x86_64: '035ad7aa120490b60a987211c052ff29205d96021e529ae9d8d565c34a33e135'
  })

  depends_on 'py3_distlib'
  depends_on 'py3_platformdirs'
  depends_on 'py3_six'
  depends_on 'python3' => :logical

  no_source_build
end

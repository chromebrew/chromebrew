require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.5.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'cd6b77bee0b8c32666d6d5b4d544c2971c1cc78fdeb91e363bc9deadd0c09acc',
     armv7l: 'cd6b77bee0b8c32666d6d5b4d544c2971c1cc78fdeb91e363bc9deadd0c09acc',
       i686: '1a2ba229a038de29dfad78011e5c2a585e1ecb60e4df36028c1a7b24ab50f687',
     x86_64: '9e58a535168f85475e03ef2fa345523bbb3810fc7ec568eca466c04eda9baae7'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end

require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.5.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '546cbf4f251b8e62b8a3aece93ddd2d0bb829a4075814c89e5e12ad7cfa8d1be',
     armv7l: '546cbf4f251b8e62b8a3aece93ddd2d0bb829a4075814c89e5e12ad7cfa8d1be',
       i686: '087c3e8200fce89c57b0add0067dac053f7cfbcb494ea31e2b69612e31247ae8',
     x86_64: '141391aa56fd15f2d5f3dcd029c2046c1da4ee7557f76bda4958d84e3e9b42b6'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end

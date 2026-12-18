require 'buildsystems/pip'

class Py3_filelock < Pip
  description 'FileLock implements a platform independent file lock in Python.'
  homepage 'https://github.com/tox-dev/filelock'
  version "4.6.2-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7b65ac1e342fc14cef8c1b3f81ee6fb93b2ff479884965c707e4e486d8318980',
     armv7l: '7b65ac1e342fc14cef8c1b3f81ee6fb93b2ff479884965c707e4e486d8318980',
       i686: '110160ff43a38fd9aa369c817ea22cd445c478e61ebcb11e149023ec87a99711',
     x86_64: 'ee28543e03b5e51b2d8856aae04a1d8c72163e9e6ca490e927ed234eede8ca0d'
  })

  depends_on 'py3_python_discovery' => :logical
  depends_on 'python3' => :logical

  no_source_build
end

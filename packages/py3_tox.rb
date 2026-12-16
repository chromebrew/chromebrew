require 'buildsystems/pip'

class Py3_tox < Pip
  description 'Command line driven CI frontend and development task automation tool.'
  homepage 'https://tox.readthedocs.io/'
  version "4.69.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a35d738fe5505c911b0a79aaf3fce0fc21efa575e2ef345c7026b1d0959f8f4f',
     armv7l: 'a35d738fe5505c911b0a79aaf3fce0fc21efa575e2ef345c7026b1d0959f8f4f',
       i686: '97f80511c15ae7005de6badf0aaad4bcaa4a15f1e6e84e6a5f01965704c66e7f',
     x86_64: '4aba7fd160c825d9768af6654177956089ec5670a323dd9027615cafae73ede7'
  })

  depends_on 'py3_filelock'
  depends_on 'py3_packaging'
  depends_on 'py3_pluggy'
  depends_on 'py3_py'
  depends_on 'py3_six'
  depends_on 'py3_toml'
  depends_on 'py3_virtualenv'
  depends_on 'python3' => :logical

  no_source_build
end

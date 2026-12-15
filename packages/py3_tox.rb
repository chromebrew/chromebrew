require 'buildsystems/pip'

class Py3_tox < Pip
  description 'Command line driven CI frontend and development task automation tool.'
  homepage 'https://tox.readthedocs.io/'
  version "4.69.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9e70659258b54ff528b31e1b913aff4bd95a28dbb645ac66ebd3bf6a2e3f2c6b',
     armv7l: '9e70659258b54ff528b31e1b913aff4bd95a28dbb645ac66ebd3bf6a2e3f2c6b',
       i686: 'f854a771f688ad217b2c513b24ffde3cdff2b1188960f72322279760636dced1',
     x86_64: '3cec9d7a93152326371ca97f253a333c5599feb2d01792e2fd480a0040433e40'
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

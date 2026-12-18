require 'buildsystems/pip'

class Py3_virtualenv < Pip
  description 'Virtualenv is a Virtual Environment builder for Python.'
  homepage 'https://virtualenv.pypa.io/'
  version "21.19.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5ba5fc798021490530b95050348a5254b9b4d51d7b6dff4840b01c841e040ad7',
     armv7l: '5ba5fc798021490530b95050348a5254b9b4d51d7b6dff4840b01c841e040ad7',
       i686: 'cf33443a21d290eaef71df0ee855982828f73b1abd176931632dbf8232e8b0c9',
     x86_64: '5448167d8441d37a9e553f109b6a65631cec0bd722ba8e016b26e04057e0a7dc'
  })

  depends_on 'py3_distlib'
  depends_on 'py3_platformdirs'
  depends_on 'py3_six'
  depends_on 'python3' => :logical

  no_source_build
end

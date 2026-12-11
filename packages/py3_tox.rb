require 'buildsystems/pip'

class Py3_tox < Pip
  description 'Command line driven CI frontend and development task automation tool.'
  homepage 'https://tox.readthedocs.io/'
  version "4.68.3-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'cad568efb467b81594efeace08263b2889342cd42c808833efce44b460225f70',
     armv7l: 'cad568efb467b81594efeace08263b2889342cd42c808833efce44b460225f70',
       i686: '4fcc5d05f3c1a6bf809b182a531328f85171249fbcd7eebfc91e42c9fd47bd2f',
     x86_64: '4f13326acd35231b91bc4aa74b9c1fdd77693140d13af1766bb5908d9adabe75'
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

require 'buildsystems/pip'

class Py3_tox < Pip
  description 'Command line driven CI frontend and development task automation tool.'
  homepage 'https://tox.readthedocs.io/'
  version "4.71.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '94f23d6e6921817351483e5c1832d89ca5a6958a603abeb8527119cc512ddc18',
     armv7l: '94f23d6e6921817351483e5c1832d89ca5a6958a603abeb8527119cc512ddc18',
       i686: '43506a41d57bbb2c96c4c74e9af31aeb9a85f98fb1f98b19fb225e6819e66d09',
     x86_64: 'c897ee5bd87b083bd2aba91ae393cbad64ca79c96765ba016e6ebd432aeae02d'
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

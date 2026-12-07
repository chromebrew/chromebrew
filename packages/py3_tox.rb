require 'buildsystems/pip'

class Py3_tox < Pip
  description 'Command line driven CI frontend and development task automation tool.'
  homepage 'https://tox.readthedocs.io/'
  version "4.67.21-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '725f4967cf59cc846837543a903ad6ea05157fea138a1dca80cca32a01979336',
     armv7l: '725f4967cf59cc846837543a903ad6ea05157fea138a1dca80cca32a01979336',
       i686: '998f1f1f23ad0cf334d4c121b954bf5b0dc21b3497b392ef821fe357f80f4cfd',
     x86_64: '3d40375a8ad3344b6b93294aa7d00a9763f4cb49a4affca0f6a6e33e6f2bffa4'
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

require 'buildsystems/pip'

class Py3_tox < Pip
  description 'Command line driven CI frontend and development task automation tool.'
  homepage 'https://tox.readthedocs.io/'
  version "4.70.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0822cc20c6626a3109788847423d69646af908444bf1d7b680e37f806ead8815',
     armv7l: '0822cc20c6626a3109788847423d69646af908444bf1d7b680e37f806ead8815',
       i686: 'b8591a76c02644db632e05dc035262497099e57696630b93ca509e44f3ff43b2',
     x86_64: 'c0086b3d723e4b9fee2860e6807d52271c4bc800572310f05f18fcd1e7d44aca'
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

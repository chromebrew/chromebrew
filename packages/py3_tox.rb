require 'buildsystems/pip'

class Py3_tox < Pip
  description 'Command line driven CI frontend and development task automation tool.'
  homepage 'https://tox.readthedocs.io/'
  version "4.67.19-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5898d2da1ff87610fa4a99ab28b4fc41002d2f5e6143c8d7a995a64100655beb',
     armv7l: '5898d2da1ff87610fa4a99ab28b4fc41002d2f5e6143c8d7a995a64100655beb',
       i686: 'a392366105ccc8bcdd9df678d97d676a1ec9eb4a29865a4ef2112fa68854e3b3',
     x86_64: '3f8bc09b7bab0aefd70008b8919a8dadc7290ca6f162c65d285888685a8a76fc'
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

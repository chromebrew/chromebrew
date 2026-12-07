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
    aarch64: '92434b9ac50a5bedbaa0d169ebeed2bc3109aab972b23003a061195c58897487',
     armv7l: '92434b9ac50a5bedbaa0d169ebeed2bc3109aab972b23003a061195c58897487',
       i686: '68e90c60915634ed8bc10f6c5665261237f8475231518470fea6174c9a15b9fc',
     x86_64: 'ae0f02ed5c25c04a713542489deb76e6208571fb7ab751d74b264930dfba51ad'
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

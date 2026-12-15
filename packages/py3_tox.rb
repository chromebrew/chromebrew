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
    aarch64: '56b768db358287f97552a716be3367f262ac9d10998f8ea6d48859741f06d2f5',
     armv7l: '56b768db358287f97552a716be3367f262ac9d10998f8ea6d48859741f06d2f5',
       i686: '935e8f27460c3a6d18551cb521ac1ccb9a3bf5da06eb52cfb93bb16ce1018e76',
     x86_64: '745849d074ff17beb2112d539f6b9f631f0c07e5545669f48c41697b58be4964'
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

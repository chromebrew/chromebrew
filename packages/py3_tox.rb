require 'buildsystems/pip'

class Py3_tox < Pip
  description 'Command line driven CI frontend and development task automation tool.'
  homepage 'https://tox.readthedocs.io/'
  version "4.71.1-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8374895556ae1344d73c739efb5a2e98d109458472e7dda666accc385eb6ec2f',
     armv7l: '8374895556ae1344d73c739efb5a2e98d109458472e7dda666accc385eb6ec2f',
       i686: '475f6a5291ae81711f2297cd4f2fa996a9dc40c9aadfc3e4b707767b351b8126',
     x86_64: 'bc22154342ca91c72251c2e79d5d2a5b10d1034d502548cbc358938a35cd3afe'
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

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
    aarch64: '4806a7fd97cf48b552ace3892f60bc23ed00fd71379a29545971ee88b0f058a0',
     armv7l: '4806a7fd97cf48b552ace3892f60bc23ed00fd71379a29545971ee88b0f058a0',
       i686: '1905a40137ffb53be326d6c114c75bde5682cd8ddbaa60399c8fbb483fcb1ef4',
     x86_64: '53a3ffa65bd80278e3434f6f755fd1ec8de318d40abe34296e0149eeace40165'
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

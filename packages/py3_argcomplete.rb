require 'buildsystems/pip'

class Py3_argcomplete < Pip
  description 'Argcomplete provides bash completion for argparse.'
  homepage 'https://kislyuk.github.io/argcomplete/'
  version "3.9.3-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '11461166a64c8f2c5843d17a3bde11f711e4f71882092a5a3e293b650072e666',
     armv7l: '11461166a64c8f2c5843d17a3bde11f711e4f71882092a5a3e293b650072e666',
       i686: '5c47e200a8598bf33d6c3a215584afbbf38c3b59bfa6fd6272e04749d3db33e0',
     x86_64: 'eaf27910d63e67d3e343a19fda3a00171a7eb80c3e75c7b95273644b64e389ec'
  })

  depends_on 'python3' => :logical

  no_source_build
end

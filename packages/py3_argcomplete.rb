require 'buildsystems/pip'

class Py3_argcomplete < Pip
  description 'Argcomplete provides bash completion for argparse.'
  homepage 'https://kislyuk.github.io/argcomplete/'
  version "3.9.1-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1a1d8b10e48d2ce5c2c7742a92f860e552d43243520cd889ab996165dabb7ae6',
     armv7l: '1a1d8b10e48d2ce5c2c7742a92f860e552d43243520cd889ab996165dabb7ae6',
       i686: '1c0887727d0f534ce063d2a6b7e8839f859e3bb55482ce088ca3278f541bfec8',
     x86_64: '8cf16c2498579bd00e5613bb400718e51ebd2ef284f802913520936f07739e05'
  })

  depends_on 'python3' => :logical

  no_source_build
end

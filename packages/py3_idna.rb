require 'buildsystems/pip'

class Py3_idna < Pip
  description 'IDNA provides internationalized domain names for Python.'
  homepage 'https://github.com/kjd/idna/'
  version "3.22-#{CREW_PY_VER}"
  license 'BSD-3'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '873744e16c9b8a5d3d4a48adbfa2b2683fd23b1258dec73ecb2442be13860027',
     armv7l: '873744e16c9b8a5d3d4a48adbfa2b2683fd23b1258dec73ecb2442be13860027',
       i686: 'dd1df2211ab347668cfacb660350846c4880fd53997fb7ea5ce5f81492ee4e33',
     x86_64: '47cae2f60b6e8fae711362cf6c3d5adecd26e415fb3b4f17b5a718943a81f781'
  })

  depends_on 'python3' => :logical

  no_source_build
end

require 'buildsystems/pip'

class Py3_idna < Pip
  description 'IDNA provides internationalized domain names for Python.'
  homepage 'https://github.com/kjd/idna/'
  version "3.21-#{CREW_PY_VER}"
  license 'BSD-3'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '70d1102bf5f8f0de23197d2ef6d92749d0cdb7e8a12405a31897348140c19df0',
     armv7l: '70d1102bf5f8f0de23197d2ef6d92749d0cdb7e8a12405a31897348140c19df0',
       i686: '270f76115528b35bec285f342b40c2420fb9792734b8153ba13c4ebbafff2c5e',
     x86_64: 'c70608f782df428e3376bdd7933eb09c8b765a38d508ed86935af6a4b9904913'
  })

  depends_on 'python3' => :logical

  no_source_build
end

require 'buildsystems/pip'

class Sqlmap < Pip
  description 'sqlmap is an open source penetration testing tool that automates the process of detecting and exploiting SQL injection flaws and taking over of database servers.'
  homepage 'https://sqlmap.org/'
  version "1.10.12-#{CREW_PY_VER}"
  license 'GPL-2'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2d1255ecaeb80815c380ec70275326bc5212088d3ae2e2efd78de2d7a88b22e7',
     armv7l: '2d1255ecaeb80815c380ec70275326bc5212088d3ae2e2efd78de2d7a88b22e7',
       i686: '2ebfaa644649faf86e17959a6ea690a2cc9d389c216d72fc276bde1c15deec4e',
     x86_64: '8ef4adee0e5d258766195483381b523dff68e01f91eb42770459f59c2c88beb3'
  })

  depends_on 'python3' => :logical
  depends_on 'python3', '>= 3.12.0'

  no_source_build
end

require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.44.17-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e9405612db8928144ea6dc01add7132b8baf79e95195d0fff24caa7cfb6a5443',
     armv7l: 'e9405612db8928144ea6dc01add7132b8baf79e95195d0fff24caa7cfb6a5443',
       i686: 'a999920624516a0c79f51df6e3274ef234570a749952500c1517e9c3b1251143',
     x86_64: '1a9ea2460cfcd6bde51879ee8a4debae35c118024673f32af12315ef151dbf54'
  })

  depends_on 'python3' => :logical

  no_source_build
end

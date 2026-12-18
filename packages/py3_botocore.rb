require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.3-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f29eb9bfaa72da73f3189b5d2aa1e8c215634cc9a649251f9f76280a1526aea1',
     armv7l: 'f29eb9bfaa72da73f3189b5d2aa1e8c215634cc9a649251f9f76280a1526aea1',
       i686: '158d243f1121d3d2bbd47a4603249e19a2857460e5f557ffaaddf3ae1ef51b1c',
     x86_64: '901c050628a6c4dbdfbec3375162f4fb722a28c6f565b5f1dccc7697e8bd8444'
  })

  depends_on 'python3' => :logical

  no_source_build
end

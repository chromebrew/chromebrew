require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.44.23-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e08469eff37e6e5ebc1e1c9deee2d5d9963b7b4eda1f750a0d7527507f01f34e',
     armv7l: 'e08469eff37e6e5ebc1e1c9deee2d5d9963b7b4eda1f750a0d7527507f01f34e',
       i686: 'b866463c6f5f9ab9544b76aabfaf4d7bc5c3e567b54fead30336af1b3de0dcab',
     x86_64: '06821bd62fdd2359998f54a708ddfc1b75ec8087ba534d2cfad2e127cbcb78e1'
  })

  depends_on 'python3' => :logical

  no_source_build
end

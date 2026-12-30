require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.45.10-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '51441ba4c1a924c00b2c4fab25fb60e6ea2e2e19ea3394b6555a9abb57538438',
     armv7l: '51441ba4c1a924c00b2c4fab25fb60e6ea2e2e19ea3394b6555a9abb57538438',
       i686: 'b26eb3f89a0fda298534cfad60456919b00dd3bd5140721cc9b8c1ebc0b5a2a1',
     x86_64: '2cbb22531be1639c8748c8338b1feac8f36e0991849a0c7f3525fe043aabc559'
  })

  depends_on 'python3' => :logical

  no_source_build
end

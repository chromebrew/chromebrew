require 'buildsystems/pip'

class Py3_botocore < Pip
  description 'Low-level, data-driven core of boto 3.'
  homepage 'https://github.com/boto/botocore'
  version "1.44.19-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '638f0c5103718d7c990ab03e6c95d399df9eec7caf8a8c127812f60d6be0d279',
     armv7l: '638f0c5103718d7c990ab03e6c95d399df9eec7caf8a8c127812f60d6be0d279',
       i686: '52d89b52e771550b66f2090b0b3bce50234be240faf21317c5a29f17c1baeed7',
     x86_64: '36d163e1bf228349c881e253d41e14b6afe48e631523788662f39923e686aa00'
  })

  depends_on 'python3' => :logical

  no_source_build
end

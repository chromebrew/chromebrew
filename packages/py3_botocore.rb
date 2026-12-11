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
    aarch64: '205381ea9709522b53ba2155488e8517ace4f3d71b028c494769d1e34da79255',
     armv7l: '205381ea9709522b53ba2155488e8517ace4f3d71b028c494769d1e34da79255',
       i686: 'f9858044067a9f9cf379582e44fb95abc88b83b016455509af2c348eb81e15df',
     x86_64: '8c66c144479ccc681d55855119b2076b5a6316fd355404ab2d17690e1625ea55'
  })

  depends_on 'python3' => :logical

  no_source_build
end

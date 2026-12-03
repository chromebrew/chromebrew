require 'buildsystems/pip'

class Py3_pyopenssl < Pip
  description 'PyOpenSSL is a Python wrapper module around the OpenSSL library.'
  homepage 'https://www.pyopenssl.org/'
  version "26.5.1-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4aa38ee2e7d1575afe285f0a07972aed74aeaae5b4e4408a7c1b7ec15bb20089',
     armv7l: '4aa38ee2e7d1575afe285f0a07972aed74aeaae5b4e4408a7c1b7ec15bb20089',
       i686: '9d7c6926ab5793b10bb83a31a4c267e2a75cca2e7f95e9007aa47b8d62d276fe',
     x86_64: '3a0096522739f66b36253335f31ebf7f0d378e868165d9d05a5f8758f4362d29'
  })

  depends_on 'openssl'
  depends_on 'py3_cryptography'
  depends_on 'py3_six'
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
end

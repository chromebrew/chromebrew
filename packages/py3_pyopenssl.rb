require 'buildsystems/pip'

class Py3_pyopenssl < Pip
  description 'PyOpenSSL is a Python wrapper module around the OpenSSL library.'
  homepage 'https://www.pyopenssl.org/'
  version "26.4.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7c6448cb982fe2765bf828c31292f71dccb21bb5ef6495a75bd7b873a7bbd043',
     armv7l: '7c6448cb982fe2765bf828c31292f71dccb21bb5ef6495a75bd7b873a7bbd043',
       i686: 'b6b7d05483c6c7998d06ec3668ac8afe1368ac0de38a4e2c4880a0f95545d1f4',
     x86_64: 'e6e8a5f1ec419349697f34d4c6e06b228e2fb9e8055a39930681359e327fb04e'
  })

  depends_on 'openssl'
  depends_on 'py3_cryptography'
  depends_on 'py3_six'
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
end

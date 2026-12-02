require 'buildsystems/pip'

class Py3_bcrypt < Pip
  description 'Modern password hashing for your software and your servers.'
  homepage 'https://github.com/pyca/bcrypt/'
  version "5.1.0-#{CREW_PY_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'eaeb8219935f4aa0879089454538594a7b7b7be87be396400430ca13b04153ab',
     armv7l: 'eaeb8219935f4aa0879089454538594a7b7b7be87be396400430ca13b04153ab',
       i686: 'e1a75a1c3abe1a332c4cce5b00d63a328f5afccb53c8aaec39e58f54c25f68bd',
     x86_64: '8737133ed60342101cd2c0531259db7da1ecc9fd888f7f715fdf52943f99d4e5'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3'
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
end

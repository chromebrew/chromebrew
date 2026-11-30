require 'buildsystems/pip'

class Py3_lxml < Pip
  description 'LXML is a Python library for processing XML and HTML.'
  homepage 'https://lxml.de/'
  version "6.2.1-#{CREW_PY_VER}"
  license 'BSD-3'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a7ebf886a629fd24aa4680cb98080c1bd56c2c61d29a61c33209d594b588e5e2',
     armv7l: 'a7ebf886a629fd24aa4680cb98080c1bd56c2c61d29a61c33209d594b588e5e2',
       i686: 'c47ef1cf315247e13e0bf78b877bc26fc59d71011f2029e1a116666a671d7754',
     x86_64: '34ff923601b4a0ca8ecc5d8b35ef63e3b176ea0bff01ad0202dc1a301e78e432'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libxml2' => :library
  depends_on 'libxslt' => :library
  depends_on 'py3_cython' => :build
  depends_on 'python3' => :logical
  depends_on 'zlib' => :library

  no_source_build
end

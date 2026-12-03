require 'buildsystems/pip'

class Py3_cryptography < Pip
  description 'Cryptography provides cryptographic recipes and primitives to Python developers.'
  homepage 'https://cryptography.io/'
  version "51.0.0-#{CREW_PY_VER}"
  license 'MIT'
  compatibility 'all'
  source_url 'SKIP'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3d1c91ea212f26248dee5068c9266657ea26cdfabce376bd746d739e5ce77467',
     armv7l: '3d1c91ea212f26248dee5068c9266657ea26cdfabce376bd746d739e5ce77467',
       i686: 'c04e9b88e552fb2016e383e3871402a081e945a99d8bc7472885d6c61e82fbab',
     x86_64: 'd6bba5e4e117747c7115b26c704dcbd2896518d3645cad6aa8b942c411456993'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
  depends_on 'py3_cffi' => :library
  depends_on 'py3_pycparser' => :build
  depends_on 'py3_typing_extensions' => :library
  depends_on 'python3' => :logical
  depends_on 'rust' => :build

  no_source_build
end

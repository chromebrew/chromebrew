require 'buildsystems/cmake'

class Qpdf < CMake
  description 'QPDF is a command-line program that does structural, content-preserving transformations on PDF files.'
  homepage 'https://qpdf.sourceforge.io/'
  version '12.4.3'
  license 'Apache-2.0 or Artistic-2'
  compatibility 'all'
  source_url 'https://github.com/qpdf/qpdf.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8c6549e492612e52604c699499b7cc9ef9ca63ca761fa10fec7c50c344c7fbca',
     armv7l: '8c6549e492612e52604c699499b7cc9ef9ca63ca761fa10fec7c50c344c7fbca',
       i686: '1462169d010f9b9aa264826a3d3c988e7dc2c572feda28036918fb2fb45c674f',
     x86_64: 'c532e8d735b0ef20805cefee8bf2c01a311f0a8b350dcf7f9a631588f2f7f2dc'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gnutls' => :library
  depends_on 'libjpeg_turbo' => :library
  depends_on 'openssl' => :library
  depends_on 'zlib' => :library
end

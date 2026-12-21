require 'buildsystems/cmake'

class Qpdf < CMake
  description 'QPDF is a command-line program that does structural, content-preserving transformations on PDF files.'
  homepage 'https://qpdf.sourceforge.io/'
  version '12.4.4'
  license 'Apache-2.0 or Artistic-2'
  compatibility 'all'
  source_url 'https://github.com/qpdf/qpdf.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6b412b8a17229660c26dcb07b1bc628a0fc82ec148380b8410eaf0da80be5bbe',
     armv7l: '6b412b8a17229660c26dcb07b1bc628a0fc82ec148380b8410eaf0da80be5bbe',
       i686: 'e82d9f060f023fac4302406b1be6ba9fa37f651e9efa92b7dea50862e132f3cf',
     x86_64: 'cbf8226ecda1d684a7f01821e5f0dc01ffec799d7f4d4f1dba37f3ebbaf06e9d'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gnutls' => :library
  depends_on 'libjpeg_turbo' => :library
  depends_on 'openssl' => :library
  depends_on 'zlib' => :library
end

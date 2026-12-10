# Adapted from Arch Linux cmocka PKGBUILD at:
# https://github.com/archlinux/svntogit-community/raw/packages/cmocka/trunk/PKGBUILD

require 'buildsystems/cmake'

class Cmocka < CMake
  description 'Elegant unit testing framework for C with support for mock objects'
  homepage 'https://cmocka.org/'
  version '2.0.5'
  license 'Apache-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://cmocka.org/files/#{version.sub(/\.\d+$/, '')}/cmocka-#{version}.tar.xz"
  source_sha256 '84303d93cff31654a52deb500b2593dac188abd4420bafa9cf7ed346670368c1'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6c60a3f1cac8e3e9115808e27a93c888d35ce9e1badb3d2da0283c9e3cb720b2',
     armv7l: '6c60a3f1cac8e3e9115808e27a93c888d35ce9e1badb3d2da0283c9e3cb720b2',
     x86_64: '9eecc341ec43a77599db46a23d1ebb29c8014b1eb7d4e64cc2e38367b4ac7a1b'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'graphviz' => :build
  depends_on 'llvm_dev' => :build

  cmake_options '-DBUILD_TESTING=OFF'
end

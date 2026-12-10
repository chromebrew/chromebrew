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
    aarch64: 'b6ef97a08162d2753ee2fd884317b63ca2bf2b96942197e0cd30172e9f0a1b51',
     armv7l: 'b6ef97a08162d2753ee2fd884317b63ca2bf2b96942197e0cd30172e9f0a1b51',
     x86_64: 'a722ad16c4f70e4ef0f2f9572f0c3a3a4e7f679c1d31eca5222ee3187982efc5'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'graphviz' => :build
  depends_on 'llvm_dev' => :build

  cmake_options '-DBUILD_TESTING=OFF'
end

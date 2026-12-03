# Adapted from Arch Linux cmocka PKGBUILD at:
# https://github.com/archlinux/svntogit-community/raw/packages/cmocka/trunk/PKGBUILD

require 'buildsystems/cmake'

class Cmocka < CMake
  description 'Elegant unit testing framework for C with support for mock objects'
  homepage 'https://cmocka.org/'
  version '2.0.4'
  license 'Apache-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://cmocka.org/files/#{version.sub(/\.\d+$/, '')}/cmocka-#{version}.tar.xz"
  source_sha256 '3791c0dbdb3f685a6f199c1f80b75a02b3eb5f43c807163eb7e684f2342a6565'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7bd36e8bfb535e2455c4b138b08aa741b564108ee8c9855a00c0f091e8d73635',
     armv7l: '7bd36e8bfb535e2455c4b138b08aa741b564108ee8c9855a00c0f091e8d73635',
     x86_64: '16ac443fd12f8bc40e0c7c6356aeb8bb7111f3369f7203b8335ff5775015bd89'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'graphviz' => :build
  depends_on 'llvm_dev' => :build

  cmake_options '-DBUILD_TESTING=OFF'
end

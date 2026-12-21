# Adapted from Arch Linux libngtcp2 PKGBUILD at:
# https://gitlab.archlinux.org/archlinux/packaging/packages/libngtcp2/-/blob/main/PKGBUILD?ref_type=heads

require 'buildsystems/cmake'

class Libngtcp2 < CMake
  description 'Implementation of IETF QUIC protocol'
  homepage 'https://github.com/ngtcp2/ngtcp2'
  version '1.27.0'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/ngtcp2/ngtcp2.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3be202690f4927a32518265bcd2c7ff29ed457abb8c03eb4959cac36d6fe7bbc',
     armv7l: '3be202690f4927a32518265bcd2c7ff29ed457abb8c03eb4959cac36d6fe7bbc',
       i686: '6ea46753724084365f3f14dd2503928a964634fbb0ee4990a64e46ec802579fe',
     x86_64: '36d03a5b22eaa8b0029252a31ff9dd063afeec4f174457a73d568bed6044d35d'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gnutls' => :library
  depends_on 'openssl' => :library

  cmake_options '-DENABLE_GNUTLS=ON \
                 -DENABLE_LIB_ONLY=ON'
end

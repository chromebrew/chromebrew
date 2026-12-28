# Adapted from Arch Linux libngtcp2 PKGBUILD at:
# https://gitlab.archlinux.org/archlinux/packaging/packages/libngtcp2/-/blob/main/PKGBUILD?ref_type=heads

require 'buildsystems/cmake'

class Libngtcp2 < CMake
  description 'Implementation of IETF QUIC protocol'
  homepage 'https://github.com/ngtcp2/ngtcp2'
  version '1.27.1'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/ngtcp2/ngtcp2.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1e950c0b58476f57702870e6e9914d306f87cb0a9f7d2e0e7c3d2542c4e5b1b6',
     armv7l: '1e950c0b58476f57702870e6e9914d306f87cb0a9f7d2e0e7c3d2542c4e5b1b6',
       i686: '4e09edee7182afbd84180323b10fd381047056f516442e73a1a88971ae4fbd4f',
     x86_64: '669b77d76652dbb40cd65cf9441c244ff3aeb571eaa08791b3fb8ff4176c1ef6'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gnutls' => :library
  depends_on 'openssl' => :library

  cmake_options '-DENABLE_GNUTLS=ON \
                 -DENABLE_LIB_ONLY=ON'
end

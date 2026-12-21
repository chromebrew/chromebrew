# Adapted from Arch Linux libnghttp3 PKGBUILD at:
# https://gitlab.archlinux.org/archlinux/packaging/packages/libnghttp3/-/blob/main/PKGBUILD?ref_type=heads

require 'buildsystems/cmake'

class Libnghttp3 < CMake
  description 'HTTP/3 library written in C'
  homepage 'https://github.com/ngtcp2/nghttp3'
  version '1.20.0'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/ngtcp2/nghttp3.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e844698dff30e8197fda5551ecc83c261a2f1052f7f6ac54e543c6569297bc75',
     armv7l: 'e844698dff30e8197fda5551ecc83c261a2f1052f7f6ac54e543c6569297bc75',
       i686: '5997d85eeed71d7167189fd2a7389e14601d355dfe0bc38e5ef6a3cfb0fc0806',
     x86_64: '310a5ba0aa480a8509ebaac25b6506d0b851a9676bf5a6fa4e9298364e462d50'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library

  cmake_options '-DENABLE_LIB_ONLY=ON'
end

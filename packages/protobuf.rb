# Adapted from Arch Linux protobuf PKGBUILD at:
# https://github.com/archlinux/svntogit-packages/raw/packages/protobuf/trunk/PKGBUILD

require 'buildsystems/cmake'

class Protobuf < CMake
  description 'Protocol Buffers - Googles data interchange format'
  homepage 'https://protobuf.dev'
  version '37.1'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/protocolbuffers/protobuf.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b1463a675b4ab786ebe6ccbb043cfec30ad3e75fccaa359b6cee063dacbdeaec',
     armv7l: 'b1463a675b4ab786ebe6ccbb043cfec30ad3e75fccaa359b6cee063dacbdeaec',
       i686: 'd78ff64b6794357c65364905e7ee74dde0aaab6147ec57216a3cf0e4adbe3b18',
     x86_64: '97ba76752ae881fafdfcd1ba87df5f73b463ab8838d300abdddac1d6c3e191ff'
  })

  depends_on 'abseil_cpp' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'zlib' => :library

  cmake_options '-Dprotobuf_BUILD_SHARED_LIBS=ON \
      -Dprotobuf_BUILD_TESTS=OFF'
end

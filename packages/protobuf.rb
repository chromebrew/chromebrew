# Adapted from Arch Linux protobuf PKGBUILD at:
# https://github.com/archlinux/svntogit-packages/raw/packages/protobuf/trunk/PKGBUILD

require 'buildsystems/cmake'

class Protobuf < CMake
  description 'Protocol Buffers - Googles data interchange format'
  homepage 'https://protobuf.dev'
  version '37.0'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/protocolbuffers/protobuf.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c168e86e03ee19cdb46951a1c8e1e6e25dd75dc5aef04a3274e72ac68a933501',
     armv7l: 'c168e86e03ee19cdb46951a1c8e1e6e25dd75dc5aef04a3274e72ac68a933501',
       i686: '03c3241e433bc194cbe2e9725f3c50614a3829e98babb9329a8c5d8863c7b41d',
     x86_64: '61b2748e576051060dddc28097c7f627db8f1d10b8d23190caca4ffa13dce647'
  })

  depends_on 'abseil_cpp' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'zlib' => :library

  cmake_options '-Dprotobuf_BUILD_SHARED_LIBS=ON \
      -Dprotobuf_BUILD_TESTS=OFF'
end

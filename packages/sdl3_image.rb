require 'buildsystems/cmake'

class Sdl3_image < CMake
  description 'SDL3_image is an image loading library that is used with the SDL2 library.'
  homepage 'https://github.com/libsdl-org/SDL_image'
  version '3.4.10'
  license 'zlib'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/libsdl-org/SDL_image.git'
  git_hashtag "release-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a31f8f20dfe5fffb74ca122a5c66b31780a91eacd1e176a54406040c95458a4b',
     armv7l: 'a31f8f20dfe5fffb74ca122a5c66b31780a91eacd1e176a54406040c95458a4b',
     x86_64: 'e76703765d45af70d6d7049869c0c9e03eec5953265d1263680d47c269bc125f'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libavif' => :build
  depends_on 'libjpeg_turbo' => :build
  depends_on 'libjxl' => :build
  depends_on 'libpng' => :build
  depends_on 'libtiff' => :build
  depends_on 'libwebp' => :build
  depends_on 'sdl3' => :library
end

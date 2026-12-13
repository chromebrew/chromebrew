# Adapted from Arch Linux sdl2-compat PKGBUILD at:
# https://gitlab.archlinux.org/archlinux/packaging/packages/sdl2-compat/-/blob/main/PKGBUILD?ref_type=heads

require 'buildsystems/cmake'

class Sdl2_compat < CMake
  description 'An SDL2 compatibility layer that uses SDL3 behind the scenes'
  homepage 'https://github.com/libsdl-org/sdl2-compat'
  version '2.32.76'
  license 'zlib'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/libsdl-org/sdl2-compat.git'
  git_hashtag "release-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1b735e92eb6f93640dc358a095c10dd7261d31d42b7e6c6b01a7a21d5c33c04c',
     armv7l: '1b735e92eb6f93640dc358a095c10dd7261d31d42b7e6c6b01a7a21d5c33c04c',
     x86_64: '274e8d1c0efeac013c5c4f6638eb15140f60321713888f83634bd1fbc976f75e'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'mesa' => :build
  depends_on 'sdl3' => :logical
end

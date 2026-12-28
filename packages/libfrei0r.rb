require 'buildsystems/cmake'

class Libfrei0r < CMake
  description 'Minimalistic API for a collection of free video effect plugins.'
  homepage 'https://frei0r.dyne.org/'
  version '3.10.0'
  license 'GPL-2'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/dyne/frei0r.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '33b7d0fda11b827b3d5f8b5d3ed48a41753792875a5be2decd5dbbdad67b4d58',
     armv7l: '33b7d0fda11b827b3d5f8b5d3ed48a41753792875a5be2decd5dbbdad67b4d58',
     x86_64: 'e6cd3e17321f35310833b7ce9dcd0445a362f4bc6281a1c8f1277b25b9c53ed0'
  })

  depends_on 'cairo' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'harfbuzz' => :library
  depends_on 'libglvnd' => :library

  # TODO: should we add gavl and enable this?
  cmake_options '-DWITHOUT_OPENCV=ON -DWITHOUT_GAVL=ON'
end

require 'buildsystems/meson'

class Libsixel < Meson
  description 'Provides a codec for DEC SIXEL graphics and some converter programs'
  homepage 'https://github.com/libsixel/libsixel'
  version '1.10.5'
  license 'MIT'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/libsixel/libsixel.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b87ffa3752794932c5a49092340e3811108f185f068abd780794d14e818d82f8',
     armv7l: 'b87ffa3752794932c5a49092340e3811108f185f068abd780794d14e818d82f8',
     x86_64: '71da3221bdd5068ad0da7b421a4f624fdf5df8d3a2902ea3e2508d846c6d20d6'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'gdk_pixbuf' => :library
  depends_on 'glib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libgd' => :library
  depends_on 'libjpeg_turbo' => :library
  depends_on 'libpng' => :library
  depends_on 'python3' => :build

  meson_options '-Dgdk-pixbuf2=enabled'
end

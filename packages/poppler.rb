require 'buildsystems/cmake'

class Poppler < CMake
  description 'Poppler is a PDF rendering library based on the xpdf-3.0 code base.'
  homepage 'https://poppler.freedesktop.org/'
  version '26.12.0'
  license 'GPL-2'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.freedesktop.org/poppler/poppler.git'
  git_hashtag "poppler-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'b703feb75121fe7a1ad96e2bed8c6ffb0eb0ba6af4972631a039d9322d5d151c',
     armv7l: 'b703feb75121fe7a1ad96e2bed8c6ffb0eb0ba6af4972631a039d9322d5d151c',
     x86_64: '0f0d31f5a09135222e5cc4bbcdd62fddd554608ec4c655adbae753b0e8aac0de'
  })

  depends_on 'boost' => :build
  depends_on 'brotli' => :library
  depends_on 'cairo' => :library
  depends_on 'curl' => :library
  depends_on 'fontconfig' => :library
  depends_on 'freetype' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gpgmepp' => :library
  depends_on 'harfbuzz' => :library
  depends_on 'lcms' => :library
  depends_on 'libjpeg_turbo' => :library
  depends_on 'libpng' => :library
  depends_on 'libtiff' => :library
  depends_on 'nss' => :library
  depends_on 'openjpeg' => :library
  depends_on 'poppler_data' => :build
  depends_on 'qt5_base' => :library
  depends_on 'zlib' => :library

  cmake_options '-DENABLE_UNSTABLE_API_ABI_HEADERS=ON \
                 -DENABLE_QT6=OFF \
                 -DBUILD_QT6_TESTS=OFF'
end

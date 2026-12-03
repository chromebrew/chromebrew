require 'buildsystems/autotools'

class Graphicsmagick < Autotools
  description 'GraphicsMagick is the swiss army knife of image processing.'
  homepage 'http://www.graphicsmagick.org/'
  version "1.3.50-#{CREW_ICU_VER}"
  license 'MIT'
  compatibility 'all'
  source_url "https://sourceforge.net/projects/graphicsmagick/files/graphicsmagick/#{version.split('-').first}/GraphicsMagick-#{version.split('-').first}.tar.xz"
  source_sha256 '86d0e17c428ca8fbd7a313879831a2d3cd8f62ff436ab906fdec0b9b83a13d8f'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9113afd7356e9c983a3715a4c67856d2768553a4f1c5a6c661f722eefb03af7e',
     armv7l: '9113afd7356e9c983a3715a4c67856d2768553a4f1c5a6c661f722eefb03af7e',
       i686: 'b7f7434057676e821934c0a0b646b624df399499d52d5074d4547626a674de4d',
     x86_64: 'f3a17ac69ae69f34a2d56c8fb5705981c8295bd33064faef7fe51ec2d627c953'
  })

  if %w[x86_64 aarch64 armv7l].include?(ARCH)
    depends_on 'freetype' => :library
    depends_on 'ghostscript' => :build
    depends_on 'harfbuzz' => :build
    depends_on 'jasper' => :library
    depends_on 'lcms' => :library
    depends_on 'libde265' => :build
    depends_on 'libdeflate' => :build
    depends_on 'libheif' => :library
    depends_on 'libice' => :library
    depends_on 'libjxl' => :library
    depends_on 'libsm' => :library
    depends_on 'libwebp' => :library
    depends_on 'libwmf' => :library
    depends_on 'freetype' => :library
    depends_on 'jasper' => :library
    depends_on 'lcms' => :library
    depends_on 'libheif' => :library
    depends_on 'libice' => :library
    depends_on 'libjxl' => :library
    depends_on 'libsm' => :library
    depends_on 'libwebp' => :library
    depends_on 'libwmf' => :library
  end
  depends_on 'py3_docutils' => :build
  depends_on 'bzip2' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'jbigkit' => :library
  depends_on 'libbsd' => :executable
  depends_on 'libjpeg_turbo' => :library
  depends_on 'libpng' => :library
  depends_on 'libtiff' => :library
  depends_on 'libtool' => :library
  depends_on 'libx11' => :library
  depends_on 'libxau' => :executable
  depends_on 'libxcb' => :executable
  depends_on 'libxdmcp' => :executable
  depends_on 'libxext' => :library
  depends_on 'libxml2' => :library
  depends_on 'msttcorefonts' => :logical
  depends_on 'py3_docutils' => :build
  depends_on 'util_linux' => :executable
  depends_on 'xzutils' => :library
  depends_on 'zlib' => :library
  depends_on 'zstd' => :library

  conflicts_with 'imagemagick7'
  no_env_options
  no_update_deps

  autotools_configure_options "--with-windows-font-dir=#{CREW_PREFIX}/share/fonts/truetype/msttcorefonts \
      --with-perl=#{CREW_PREFIX}/bin/perl \
      --disable-maintainer-mode \
      --enable-magick-compat \
      --enable-shared=yes \
      --enable-static=no \
      --with-modules \
      --with-perl \
      #{'--with-x' if %w[x86_64 aarch64 armv7l].include?(ARCH)} \
      --with-xml"

  def self.prebuild
    ConvenienceFunctions.libtoolize('jbig', 'jbigkit')
    ConvenienceFunctions.libtoolize('lzma', 'xzutils')
    ConvenienceFunctions.libtoolize('libuuid', 'util_linux')
  end
end

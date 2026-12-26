require 'buildsystems/cmake'

class Gdal < CMake
  description 'The Geospatial Data Abstraction Library is a translator for raster and vector geospatial data formats.'
  homepage 'https://gdal.org/'
  version '3.13.4'
  license 'BSD, Info-ZIP and MIT'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://download.osgeo.org/gdal/#{version}/gdal-#{version}.tar.xz"
  source_sha256 '25a42ef83b89f24686aea4f6ef83c245c507100a3733543512dad468209d819b'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c3c27bfa1f18d6fc20ce592fcfbcecbcb38fb6bd107332a678f603b077a229b7',
     armv7l: 'c3c27bfa1f18d6fc20ce592fcfbcecbcb38fb6bd107332a678f603b077a229b7',
     x86_64: '56a5fe7182b1bae62238671a5604ad97fca98dad3f022cc9b2017f9be8d708cc'
  })

  depends_on 'curl' => :library
  depends_on 'expat' => :library
  depends_on 'freeimage' => :build
  depends_on 'gcc_lib' => :library
  depends_on 'geos' => :library
  depends_on 'giflib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'hdf5' => :library
  depends_on 'json_c' => :library
  depends_on 'libaec' => :library
  depends_on 'libarchive' => :library
  depends_on 'libdeflate' => :library
  depends_on 'libheif' => :library
  depends_on 'libjpeg_turbo' => :library
  depends_on 'libjxl' => :library
  depends_on 'libpng' => :library
  depends_on 'libwebp' => :library
  depends_on 'libxml2' => :library
  depends_on 'lz4' => :library
  depends_on 'mysql' => :library if ARCH.eql?('x86_64')
  depends_on 'openexr' => :library
  depends_on 'openjpeg' => :library
  depends_on 'openssl' => :library
  depends_on 'pcre2' => :library
  depends_on 'poppler' => :library
  depends_on 'proj' => :library
  depends_on 'py3_numpy' => :build
  depends_on 'qhull' => :library
  depends_on 'sqlite' => :library
  depends_on 'swig' => :build
  depends_on 'unixodbc' => :library
  depends_on 'xercesc' => :library
  depends_on 'xzutils' => :library
  depends_on 'zlib' => :library
  depends_on 'zstd' => :library

  cmake_options '-DGDAL_USE_TIFF_INTERNAL=ON \
    -DGDAL_USE_GEOTIFF_INTERNAL=ON'
end

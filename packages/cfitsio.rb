require 'buildsystems/cmake'

class Cfitsio < CMake
  description 'A library of C and Fortran subroutines for reading and writing data files in FITS Flexible Image Transport System data format'
  homepage 'https://heasarc.gsfc.nasa.gov/fitsio/'
  version '4.8.0'
  license 'ISC'
  compatibility 'all'
  source_url "https://heasarc.gsfc.nasa.gov/FTP/software/fitsio/c/cfitsio-#{version}.tar.gz"
  source_sha256 'eaf067d2df06a8d46da0041d2e57328b259c6de67d97dc4764081b013760cd73'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a2384664e1b1768ec303ab9ad8efcf65cb09a0557a7573200f3e771883e91db8',
     armv7l: 'a2384664e1b1768ec303ab9ad8efcf65cb09a0557a7573200f3e771883e91db8',
       i686: 'beba00c28cb90bbaa17cd0d88d099c434f10a557a3cf7e433de784e569248063',
     x86_64: '6854d539ad17de665606c53b3f525282288cc5648762d1f2e5dfe0f984b51b6c'
  })

  depends_on 'curl' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'zlib' => :library
end

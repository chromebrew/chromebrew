# Adapted from Arch Linux libcdr PKGBUILD at:
# https://github.com/archlinux/svntogit-packages/raw/packages/libcdr/trunk/PKGBUILD

require 'buildsystems/autotools'

class Libcdr < Autotools
  description 'CorelDraw file format importer library for LibreOffice'
  homepage 'https://wiki.documentfoundation.org/DLP/Libraries/libcdr'
  version "0.1.11-#{CREW_ICU_VER}"
  license 'GPL2 LGPL2.1 MPL'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://dev-www.libreoffice.org/src/libcdr/libcdr-#{version.split('-')[0]}.tar.xz"
  source_sha256 '63943c9777deab7c67cb82d117e7d68f712239469bedf053e1baea96fd484b2d'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '92dd477893bed29221fd681b62edde53b0b9bea0f6a34c7e90b2cb13c3b014d4',
     armv7l: '92dd477893bed29221fd681b62edde53b0b9bea0f6a34c7e90b2cb13c3b014d4',
     x86_64: '83a7ef582f03ec05eec57b0221dd85633b4f064ec8703ceea97eb8b0d804378b'
  })

  depends_on 'boost' => :build
  depends_on 'cppunit' => :build
  depends_on 'doxygen' => :build
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'icu4c' => :library
  depends_on 'lcms' => :library
  depends_on 'librevenge' => :library
  depends_on 'libwpg' => :build
  depends_on 'zlib' => :library
end

require 'buildsystems/autotools'

class Mtools < Autotools
  description 'Mtools is a collection of utilities to access MS-DOS disks from GNU and Unix without mounting them.'
  homepage 'https://www.gnu.org/software/mtools/'
  version '4.0.51'
  license 'GPL-3'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://ftp.gnu.org/gnu/mtools/mtools-#{version}.tar.lz"
  source_sha256 'b2ff1befd2b4635b6ff65dd658d83f70329394708c01369399aee3d65c19e611'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd2d4f4fb47d344a92afa2867f5dc1865016bb058fa62dcaaabbcfe11239b2d9f',
     armv7l: 'd2d4f4fb47d344a92afa2867f5dc1865016bb058fa62dcaaabbcfe11239b2d9f',
     x86_64: '30ffa9bc8891b97c92e98b3159e7efa6476cd197c020564fcd7d1476fc231028'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libiconv' => :executable

  autotools_configure_options '--without-x'
end

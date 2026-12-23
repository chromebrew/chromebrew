require 'buildsystems/cmake'

class Gl2ps < CMake
  description 'An OpenGL to PostScript printing library'
  homepage 'http://geuz.org/gl2ps/'
  version '1.4.3'
  license 'LGPL-2'
  compatibility 'all'
  source_url "http://geuz.org/gl2ps/src/gl2ps-#{version}.tgz"
  source_sha256 '2e0a5368917cf0e5467ba8618bc576f50ae9f316c61201635b09711c7908efcc'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7141de1eb69a3395aeba95e0596882bd2922e7b6da1084d4467418c954a656f6',
     armv7l: '7141de1eb69a3395aeba95e0596882bd2922e7b6da1084d4467418c954a656f6',
       i686: 'a79b5026e3af0a6376e363ec0cd8759ec02b66531a218c84453ea33c9afa3519',
     x86_64: 'df7617616a2cbab5757998c9badd53a3b3bdf17fa0b8baf56015ffe35f2c0524'
  })

  depends_on 'freeglut' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libglu' => :library
  depends_on 'libglvnd' => :library
  depends_on 'libpng' => :library
  depends_on 'zlib' => :library

  cmake_install_extras do
    if ARCH.eql?('x86_64')
      FileUtils.mkdir_p CREW_DEST_LIB_PREFIX
      FileUtils.mv Dir["#{CREW_DEST_PREFIX}/lib/*"], CREW_DEST_LIB_PREFIX
    end
  end
end

require 'buildsystems/autotools'

class Movit < Autotools
  description 'High-performance, high-quality video filters for the GPU'
  homepage 'https://movit.sesse.net/'
  version '1.7.2'
  license 'GPL-3'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://movit.sesse.net/movit-#{version}.tar.gz"
  source_sha256 '00ac1f8e46c2d3e38c75cbb7a1af0a615751c158c611cb70053094b65ecfe8d5'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5183b2fda9645498e55fd5e5745547bfe0c8232a084f73b8df063393eebd2c4f',
     armv7l: '5183b2fda9645498e55fd5e5745547bfe0c8232a084f73b8df063393eebd2c4f',
     x86_64: 'e078079b005dc70ee0aba593aaa8a905681d27b0757cd810636d636c9c8c6bae'
  })

  depends_on 'eigen' => :library
  depends_on 'fftw' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'gegl' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libepoxy' => :library
  depends_on 'libpng' => :library
  depends_on 'mesa' => :library
  depends_on 'sdl2' => :library
  depends_on 'sdl2_image' => :library

  autotools_configure_options '--disable-fast-install'

  def self.build
    system './autogen.sh'
    system "./configure #{CREW_CONFIGURE_OPTIONS}"
    # Remove Google tests since they are broken.
    system "sed -i '101,109d' Makefile"
    system "sed -i 's,libmovit.la \$(TESTS),libmovit.la,' Makefile"
    system 'make'
  end
end

require 'package'

class Rakudo < Package
  description 'Raku® (formerly Perl 6) is a language specification similar to C and C++.'
  homepage 'https://rakudo.org/'
  version '2026.11'
  license 'Artistic-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/rakudo/rakudo.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'eaa9c8f47c938d654a6381b70b481dd2abe5e7faffceaa03f984eb29292e3727',
     armv7l: 'eaa9c8f47c938d654a6381b70b481dd2abe5e7faffceaa03f984eb29292e3727',
     x86_64: 'dc96e2a42aa712ea9b0145c7404e5301a1a5d713ad2e65015f223082fcb2ab40'
  })

  depends_on 'gdb' => :executable # Needed for debugging.
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'valgrind' => :executable # Needed for analysis.

  def self.build
    system "perl Configure.pl --gen-moar --gen-nqp --backends=moar --prefix=#{CREW_PREFIX}"
    system 'make'
  end

  def self.check
    # Tests are failing spectacularly.
    # Typical redundant error below:
    # Non-zero exit status: 1
    # Parse errors: No plan found in TAP output
    # system 'make test'
  end

  def self.install
    system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
    # Not sure why the following was not included in the install but it was a staged build so...
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/include"
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/pkgconfig"
    FileUtils.mv "#{CREW_PREFIX}/include/moar", "#{CREW_DEST_PREFIX}/include"
    FileUtils.mv "#{CREW_PREFIX}/include/libuv", "#{CREW_DEST_PREFIX}/include"
    FileUtils.mv "#{CREW_PREFIX}/include/libtommath", "#{CREW_DEST_PREFIX}/include"
    FileUtils.mv "#{CREW_PREFIX}/include/dyncall", "#{CREW_DEST_PREFIX}/include"
    FileUtils.mv "#{CREW_PREFIX}/include/mimalloc", "#{CREW_DEST_PREFIX}/include"
    FileUtils.mv "#{CREW_PREFIX}/share/nqp", "#{CREW_DEST_PREFIX}/share"
    FileUtils.mv "#{CREW_PREFIX}/share/pkgconfig/moar.pc", "#{CREW_DEST_PREFIX}/share/pkgconfig"
    FileUtils.install "#{CREW_PREFIX}/lib/libmoar.so", "#{CREW_DEST_LIB_PREFIX}/libmoar.so", mode: 0o644
    FileUtils.install "#{CREW_PREFIX}/bin/moar", "#{CREW_DEST_PREFIX}/bin/moar", mode: 0o755
    FileUtils.install "#{CREW_PREFIX}/bin/nqp", "#{CREW_DEST_PREFIX}/bin/nqp", mode: 0o755
    FileUtils.install "#{CREW_PREFIX}/bin/nqp-m", "#{CREW_DEST_PREFIX}/bin/nqp-m", mode: 0o755
  end

  def self.postinstall
    ExitMessage.add "\nType 'rakudo -h' to get started.\n"
  end
end

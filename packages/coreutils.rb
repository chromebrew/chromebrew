require 'buildsystems/autotools'

class Coreutils < Autotools
  description 'The GNU Core Utilities are the basic file, shell and text manipulation utilities of the GNU operating system.'
  homepage 'https://www.gnu.org/software/coreutils/coreutils.html'
  version '9.13'
  license 'GPL-3'
  compatibility 'all'
  source_url "https://ftp.gnu.org/gnu/coreutils/coreutils-#{version}.tar.xz"
  source_sha256 '10eecd69e248a3c78c8103acbedb28eaa40e8d411f0f2bc779ba1c016daa78f9'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd6a5b7b6660cf268de6740c53a35ff076ddbdf84f75f1d23b6e6c52cd9e70b4b',
     armv7l: 'd6a5b7b6660cf268de6740c53a35ff076ddbdf84f75f1d23b6e6c52cd9e70b4b',
       i686: 'fc60d44be21ea62c45f3878caf5330073c2356d2ee64baaa10698710657fe416',
     x86_64: '2e030b4d2874431eb5b58c8e09c077d54a845202f63f68a1f47579d83612f1e9'
  })

  depends_on 'acl' => :executable
  depends_on 'attr' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gmp' => :executable
  depends_on 'libcap' => :executable
  depends_on 'openssl' => :executable

  autotools_skip_autoreconf
  autotools_skip_bootstrap

  CREW_IN_CONTAINER ? conflicts_ok : (conflicts_with 'uutils_coreutils')

  def self.patch
    # The aclocal version is hardcoded.
    aclocal_version = `aclocal --version|head -1|cut -d' ' -f4`.chomp
    system "sed -i 's,1.18,#{aclocal_version},g' aclocal.m4"
    system "sed -i 's,1.18,#{aclocal_version},g' configure"
  end

  def self.prebuild
    File.write 'arch', <<~EOF
      #!/bin/bash
      echo #{ARCH}
    EOF
    if LIBC_VERSION.to_f < 2.29
      # The fallback threads.h from the c11threads package does not work
      # here. See https://github.com/jtsiomb/c11threads/issues/29
      FileUtils.rm_f "#{CREW_PREFIX}/include/threads.h"
      puts 'Please reinstall c11threads after this build'.lightblue unless CREW_IN_CONTAINER
    end
  end

  autotools_configure_options '--disable-year2038' unless ARCH.include?('x86_64')

  autotools_install_extras do
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/bin"
    FileUtils.install 'arch', "#{CREW_DEST_PREFIX}/bin/arch", mode: 0o755
    # Remove conflicts with psmisc package.
    %w[kill uptime].each { |f| FileUtils.rm_f "#{CREW_DEST_PREFIX}/bin/#{f}" }
  end

  # FAIL: tests/tail/inotify-dir-recreate.sh
  # run_tests
end

# Adapted from Arch Linux tevent PKGBUILD at:
# https://github.com/archlinux/svntogit-packages/raw/packages/tevent/trunk/PKGBUILD

require 'buildsystems/autotools'

class Tevent < Autotools
  description 'Event system based on the talloc memory management library'
  homepage 'https://tevent.samba.org/'
  version "0.17.4-#{CREW_PY_VER}"
  license 'LGPL'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://samba.org/ftp/tevent/tevent-#{version.split('-').first}.tar.gz"
  source_sha256 'ffe5eff04c26fba4f710942635a4e520f9000c96cf1ad0c7cab16a516d93c852'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8d4e2161c7f338e1d77e6a71bdda29760acbff6b4dbec7dc3674ba12bcde57e1',
     armv7l: '8d4e2161c7f338e1d77e6a71bdda29760acbff6b4dbec7dc3674ba12bcde57e1',
     x86_64: 'c104bb2485bbfbd9e6bb554624de453b7af8773447a71d975b6714d7c5c656ee'
  })

  depends_on 'cmocka' => :build
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libbsd' => :library
  depends_on 'libxcrypt' => :build
  depends_on 'python3' => :build
  depends_on 'talloc' => :library

  autotools_skip_configure

  def self.build
    system "./configure #{CREW_CONFIGURE_OPTIONS.sub(/--program-suffix.*/, '')} \
      --sysconfdir=#{CREW_PREFIX}/etc/samba \
      --localstatedir=#{CREW_PREFIX}/var \
      --bundled-libraries=NONE \
      --builtin-libraries=replace"
    system 'make'
  end
end

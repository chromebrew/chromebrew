# Adapted from Arch Linux talloc PKGBUILD at:
# https://github.com/archlinux/svntogit-packages/raw/packages/talloc/trunk/PKGBUILD

require 'buildsystems/autotools'

class Talloc < Autotools
  description 'Hierarchical pool based memory allocator with destructors'
  homepage 'https://talloc.samba.org/'
  version "2.6.0-#{CREW_PY_VER}"
  license 'LGPL'
  compatibility 'all'
  source_url "https://www.samba.org/ftp/talloc/talloc-#{version.split('-').first}.tar.gz"
  source_sha256 '26e4cfaaf37ef924b453079fcc08ef5deb612caf6579b11fe29ebedd6f60d93d'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e28e8f9970d802b0b5232cef4eb3d2ee14a883a78eab56e656c6a95653128f27',
     armv7l: 'e28e8f9970d802b0b5232cef4eb3d2ee14a883a78eab56e656c6a95653128f27',
       i686: '6079445e0b39b718fb5a66d7d48e6e25752ef89b60096d7c1fbb606d93de4808',
     x86_64: 'd5748df44c429a86f1252bcf210184ad6bea03aafac2a64fad993743ca5ed622'
  })

  depends_on 'docbook_xml' => :build
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libbsd' => :library
  depends_on 'libxcrypt' => :build
  depends_on 'python3' => :library

  def self.build
    system "./configure #{CREW_CONFIGURE_OPTIONS.sub(/--program-suffix.*/, '')} \
      --sysconfdir=#{CREW_PREFIX}/etc/samba \
      --localstatedir=#{CREW_PREFIX}/var \
      --bundled-libraries=NONE \
      --builtin-libraries=replace \
      --enable-talloc-compat1"
    system 'make'
  end
end

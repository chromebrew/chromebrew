require 'buildsystems/autotools'

class Tdb < Autotools
  description 'tdb is a simple database API for sharing structures between parts of Samba'
  homepage 'https://tdb.samba.org/'
  version "1.4.16-#{CREW_PY_VER}"
  license 'GPL-3'
  compatibility 'all'
  source_url "https://www.samba.org/ftp/tdb/tdb-#{version.split('-').first}.tar.gz"
  source_sha256 '2e0482c4c8578f0b740bff6b849dbe8a0c79e601edbf4f8fe25f2bee58b98ec8'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '114b2d34a3a07729b000c90a8fc48c1b7404c5f2955b125eda7c0035fb94d0cf',
     armv7l: '114b2d34a3a07729b000c90a8fc48c1b7404c5f2955b125eda7c0035fb94d0cf',
       i686: '9f9b56ffacd7cd4c4aa241860f662cacc33b5e80adbb532fb8c8f27be547e395',
     x86_64: 'ab0f23ae3e01b4c1fccb74805989fed50773e5a25f413139f2b2b6c2cd410dbf'
  })

  depends_on 'docbook_xml' => :build
  depends_on 'gcc_lib' => :library
  depends_on 'gdb' => :build
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libbsd' => :library
  depends_on 'libxslt' => :build
  depends_on 'python3' => :build

  def self.build
    system "./configure #{CREW_CONFIGURE_OPTIONS.sub(/--program-suffix.*/, '')}"
    system 'make'
  end
end

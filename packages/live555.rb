require 'package'

class Live555 < Package
  description 'This code forms a set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP).'
  homepage 'http://www.live555.com'
  version '2026.11.29'
  license 'LGPL'
  compatibility 'all'
  source_url "https://download.live555.com/live.#{version}.tar.gz"
  source_sha256 '0f9472708e3279d0ae618186859fba5bca3167d38e360771bc7af0067ef41a3c'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '106e6f27bb55cd0e34b03ba7645dfe3e9fc0214aed0364d16f3ee2df2ea919c3',
     armv7l: '106e6f27bb55cd0e34b03ba7645dfe3e9fc0214aed0364d16f3ee2df2ea919c3',
       i686: '920708a71a9e3ab3c26dfecba76cf0323425e8e10116eb459f1adfee2571aa84',
     x86_64: 'b986b2f872a6a24cdea77f4ade03f18bce5e7116bd4ece8c7265533d79e8f7c2'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'openssl' => :executable

  def self.build
    system './genMakefiles linux'
    system 'make'
  end

  def self.install
    system 'make',
           "PREFIX=#{CREW_PREFIX}",
           "LIBDIR=#{CREW_LIB_PREFIX}",
           "DESTDIR=#{CREW_DEST_DIR}",
           'INSTALL2=install_shared_libraries',
           'install'
  end
end

require 'package'

class Live555 < Package
  description 'This code forms a set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP).'
  homepage 'http://www.live555.com'
  version '2026.12.21'
  license 'LGPL'
  compatibility 'all'
  source_url "https://download.live555.com/live.#{version}.tar.gz"
  source_sha256 '621a7c37c305e6d6e7aa6f22bbdb4ffda020060519fadaeca514c3d5bcc0a64e'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '964e67b1a67a434dc03a1f7e30378173285ef76574401638e9ada1e364b44c6d',
     armv7l: '964e67b1a67a434dc03a1f7e30378173285ef76574401638e9ada1e364b44c6d',
       i686: 'e366cfdcc31a7a84563561a9f5aa721f2f33beebc8f0fa26bd0e306176a6ffb6',
     x86_64: '8251a0d1bdfa2f7d7dcdfa5a28c646a15a34d6f3f6cdae7930c75df940a28b30'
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

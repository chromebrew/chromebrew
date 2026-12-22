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
    aarch64: 'abe40befdf3f9357998958a3cacadb8c1e6dcfc25bdb8233e45b82ec643cc56c',
     armv7l: 'abe40befdf3f9357998958a3cacadb8c1e6dcfc25bdb8233e45b82ec643cc56c',
       i686: 'f51f3552ee44a3eae34f6158d54433c5ad69368c95d783098c83433c61234dd6',
     x86_64: '2b71994ae9c034bfe89c7c5662b7e4861b6de1d643bd8783e01194a81251701f'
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

require 'package'

class Live555 < Package
  description 'This code forms a set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP).'
  homepage 'http://www.live555.com'
  version '2026.12.01'
  license 'LGPL'
  compatibility 'all'
  source_url "https://download.live555.com/live.#{version}.tar.gz"
  source_sha256 '619226cecdcfbaedd4229e0abdff0f42d57dbccc4f860e170e8a57e184082e39'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd9d16c2d6d7ea3ea31f9d7f22e6302ee4b057136e35190d441fb5d685c420ab2',
     armv7l: 'd9d16c2d6d7ea3ea31f9d7f22e6302ee4b057136e35190d441fb5d685c420ab2',
       i686: '0a8ec5d0f812340d4723170ab6d84ab95a8a99349590bd8aac45a97d30050989',
     x86_64: 'f8e68f8e17dc0ae6f93fabb9a60d5f54abeddbae88a8886ec2f4875caa68cb9c'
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

require 'package'

class Live555 < Package
  description 'This code forms a set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP).'
  homepage 'http://www.live555.com'
  version '2026.12.29'
  license 'LGPL'
  compatibility 'all'
  source_url "https://download.live555.com/live.#{version}.tar.gz"
  source_sha256 'be952cbae8c7dc50eb31487ddccc122fb8acfc5dc5039e404f2a0bdf3495cb16'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '79c65f1ab96890d898960cd93fcb72721ae8034a88471a1ecd9a0228730c760c',
     armv7l: '79c65f1ab96890d898960cd93fcb72721ae8034a88471a1ecd9a0228730c760c',
       i686: '626511a2083db94319b3bb96ee4bde4e9ead03bb91d03c99d56a7801b47f2bf8',
     x86_64: '4b8e4e599da34c974e478b87d725d06bfae07bbc495444c7a9281ff72d5492c3'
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

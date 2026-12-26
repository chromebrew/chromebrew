require 'package'

class Live555 < Package
  description 'This code forms a set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP).'
  homepage 'http://www.live555.com'
  version '2026.12.25'
  license 'LGPL'
  compatibility 'all'
  source_url "https://download.live555.com/live.#{version}.tar.gz"
  source_sha256 'f437b482c9513f7e2699047261c23de1a03e94d44d8796491d736e7564d8d78e'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4e992d85a65d99ed7ed378d37663d7ed116ef1f9564506218d44bcf39c79eedc',
     armv7l: '4e992d85a65d99ed7ed378d37663d7ed116ef1f9564506218d44bcf39c79eedc',
       i686: '6d747a88eba42279c6699ff1080e1b92fa7ee210f99563c3aca476ba7fb5b759',
     x86_64: 'd3f3518873b9cee220f5de458200dbe3143315c33312bcc95c0c7ce37c03c2f5'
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

require 'package'

class Live555 < Package
  description 'This code forms a set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP).'
  homepage 'http://www.live555.com'
  version '2027.01.01'
  license 'LGPL'
  compatibility 'all'
  source_url "https://download.live555.com/live.#{version}.tar.gz"
  source_sha256 '066899ac559966d89289693250d417f781da509d73cf120601dd26f903b1d0f5'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3a73ed66ada133e1c9ed0e7c112b81f418c9f3249e514b2b417c51020aa24bfb',
     armv7l: '3a73ed66ada133e1c9ed0e7c112b81f418c9f3249e514b2b417c51020aa24bfb',
       i686: 'dd6037537bc659167640eb28cba4d64079273faa495de528d45bc14a9df7af6f',
     x86_64: '6210a2060f62864b79a736be77d9e183c4af60bf590a6d07cce511328cdd54af'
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

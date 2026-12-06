require 'package'

class Live555 < Package
  description 'This code forms a set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP).'
  homepage 'http://www.live555.com'
  version '2026.12.04'
  license 'LGPL'
  compatibility 'all'
  source_url "https://download.live555.com/live.#{version}.tar.gz"
  source_sha256 'de382d1270076a3b5cbf27954d990609b54985e887f4177f7172064afaa46888'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5753a959da9db82461cf16709041714e5d638f204e434717599cf4460921016d',
     armv7l: '5753a959da9db82461cf16709041714e5d638f204e434717599cf4460921016d',
       i686: '0cc274bab6487236e9427f823b51695bad7038947007547555da9c9ee83523ad',
     x86_64: 'ec1682938735e029a70b3e132884e20ab75321b88d07964fa287150f21e91761'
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

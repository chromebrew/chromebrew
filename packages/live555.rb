require 'package'

class Live555 < Package
  description 'This code forms a set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP).'
  homepage 'http://www.live555.com'
  version '2026.12.27'
  license 'LGPL'
  compatibility 'all'
  source_url "https://download.live555.com/live.#{version}.tar.gz"
  source_sha256 '60e929e4d4f4309e35fdf41718e3e879349fbd8dc6bf69c2b478662742cba654'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '1477dc351c472779dfa81984eaa6c1d0b45f2ce22d04e76028f25d73556858e3',
     armv7l: '1477dc351c472779dfa81984eaa6c1d0b45f2ce22d04e76028f25d73556858e3',
       i686: '5d4320ea5824025d6d988acda5d1bda0b9b790db8c959dae5a04e13d3a4211c9',
     x86_64: '27d0d57d3a71a16b4c758848ef51da31e53413ab7d1eda88591325aa8d728fe1'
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

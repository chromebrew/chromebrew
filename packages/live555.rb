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
    aarch64: '64f2749ad413d8aa4e77911d44e77ddb47604325b4c1b50b1b4fc61bbee3c0c4',
     armv7l: '64f2749ad413d8aa4e77911d44e77ddb47604325b4c1b50b1b4fc61bbee3c0c4',
       i686: 'e11c0724051075bec5ecc7e229b7445b8dcc0a040fce7f1ac23c0b4dfafc7e9b',
     x86_64: 'bd16e41ed6d725dca8e1eee0457b8285560cdb42e328cc452632e9a9178c93a3'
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

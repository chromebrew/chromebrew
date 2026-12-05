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
    aarch64: '54f9c6a9c1b738c72adb6a8d6b56a7bb151848ae5d7b0d04ca817ab41d444adc',
     armv7l: '54f9c6a9c1b738c72adb6a8d6b56a7bb151848ae5d7b0d04ca817ab41d444adc',
       i686: '6ddaca1d1d5af3a90da86d957ac187eace764c143b83d781eb2a15bd7a9d4b27',
     x86_64: '6c1b279cefe0545383779eb6d1af639082a79811781e7a6c98c6f25beceecebd'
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

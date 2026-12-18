require 'package'

class Haproxy < Package
  description 'The Reliable, High Performance TCP/HTTP Load Balancer.'
  homepage 'https://www.haproxy.org/'
  version '3.5.1'
  license 'GPL-2 and LGPL-2.1'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://www.haproxy.org/download/#{version.split('.')[0..1].join('.')}/src/haproxy-#{version}.tar.gz"
  source_sha256 'a3913d802e364dfe6be7d4ccea4b52960167b5a7060933a262b904b39242ec9f'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'e154d8e314a7095ea5c62108743d04e6a4607553870c15adfcc54769b1a5aeea',
     armv7l: 'e154d8e314a7095ea5c62108743d04e6a4607553870c15adfcc54769b1a5aeea',
     x86_64: 'dc339617f522507e909826f567af8b5f99a1e6164aceb03d3021fa88510ff96e'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libxcrypt' => :executable
  depends_on 'openssl' => :executable
  depends_on 'pcre2' => :executable
  depends_on 'zlib' => :executable

  no_fhs

  def self.build
    system 'make', "PREFIX=#{CREW_PREFIX}", 'TARGET=linux-glibc',
           'USE_OPENSSL=1', 'USE_PCRE2_JIT=1', 'USE_ZLIB=1', 'DEBUG=-s'
  end

  def self.install
    system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
  end
end

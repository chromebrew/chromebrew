require 'package'

class Haproxy < Package
  description 'The Reliable, High Performance TCP/HTTP Load Balancer.'
  homepage 'https://www.haproxy.org/'
  version '3.5.2'
  license 'GPL-2 and LGPL-2.1'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://www.haproxy.org/download/#{version.split('.')[0..1].join('.')}/src/haproxy-#{version}.tar.gz"
  source_sha256 'c20a9f99784f39ca0f198df0220db84ce6be2c80bed7d4cd17c5401c8992b9ea'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '326a040692ec7052055484c77da6ba0c6c8626df851dfeb1041d04641709c0d1',
     armv7l: '326a040692ec7052055484c77da6ba0c6c8626df851dfeb1041d04641709c0d1',
     x86_64: 'e82d8d894cf47457c630a23a236e32e0bc4a3cf0e4c1fc7b9e1cbc88e227853a'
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

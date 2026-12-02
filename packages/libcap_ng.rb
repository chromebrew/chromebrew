require 'buildsystems/autotools'

class Libcap_ng < Autotools
  description 'The libcap-ng library is intended to make programming with posix capabilities much easier than the traditional libcap library.'
  homepage 'https://people.redhat.com/sgrubb/libcap-ng/'
  version "1.0-#{CREW_PY_VER}"
  license 'LGPL-2.1'
  compatibility 'all'
  source_url 'https://github.com/stevegrubb/libcap-ng.git'
  git_hashtag "v#{version.split('-').first}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '08eb6254f13ae34375d01702ad9e1526f9c523d233dfaec548f016fd5770337d',
     armv7l: '08eb6254f13ae34375d01702ad9e1526f9c523d233dfaec548f016fd5770337d',
       i686: '564cca2204a9a6c582a97a31502b6f3416d91ea52b0bd8ce8a2e6085badeedc1',
     x86_64: 'cde1df733d30afbb2eb156719162465ee682da868278b29b2a7c0fdc219edaad'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'python3' => :build
  depends_on 'swig' => :build

  def self.patch
    system "sed -i 's,/usr/bin,#{CREW_PREFIX}/bin,g' utils/captest.c"
  end

  autotools_configure_options "--with-capability_header=#{CREW_PREFIX}/include/linux/capability.h"
end

require 'buildsystems/autotools'

class Xercesc < Autotools
  description 'Xerces-C++ is a validating XML parser written in a portable subset of C++.'
  homepage 'https://xerces.apache.org/xerces-c/'
  version "3.3.0-#{CREW_ICU_VER}"
  license 'Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/apache/xerces-c.git'
  git_hashtag "v#{version.split('-')[0]}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '64e65886027c3cf76ce1b54a31e16b4b1484e3d1f79bb16a1ef9caa1bd879871',
     armv7l: '64e65886027c3cf76ce1b54a31e16b4b1484e3d1f79bb16a1ef9caa1bd879871',
       i686: 'c8530e445446f0abe453355ad61b121337b6bc8496cb22292e9b0e9baafada94',
     x86_64: '4b18b9a89fac518c62490d2aeea9af7acc32af0d40dafac902aaa49b9323c571'
  })

  depends_on 'brotli' => :executable
  depends_on 'c_ares' => :executable
  depends_on 'curl' => :library
  depends_on 'e2fsprogs' => :executable
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'icu4c' => :library
  depends_on 'krb5' => :executable
  depends_on 'libcyrussasl' => :executable
  depends_on 'libidn2' => :executable
  depends_on 'libnghttp2' => :executable
  depends_on 'libnghttp3' => :executable
  depends_on 'libngtcp2' => :executable
  depends_on 'libpsl' => :executable
  depends_on 'libssh' => :executable
  depends_on 'libtirpc' => :executable
  depends_on 'libunistring' => :executable
  depends_on 'openldap' => :executable
  depends_on 'openssl' => :executable
  depends_on 'zlib' => :executable
  depends_on 'zstd' => :executable

  autotools_configure_options '--disable-static'
end

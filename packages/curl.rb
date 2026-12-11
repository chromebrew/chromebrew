require 'buildsystems/autotools'

class Curl < Autotools
  description 'Command line tool and library for transferring data with URLs.'
  homepage 'https://curl.se/'
  version '8.24.0'
  license 'curl'
  compatibility 'all'
  source_url "https://curl.se/download/curl-#{version}.tar.xz"
  source_sha256 'fc2186817a3966cc99567da5d7284bcd5ed0538d654a634f666ebeeeebe4b174'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ff04500df83b4e7aed00ac6573a35f6eab374ae1008603ba2f75e671f6179b7c',
     armv7l: 'ff04500df83b4e7aed00ac6573a35f6eab374ae1008603ba2f75e671f6179b7c',
       i686: '38220dcb358499cbd3ffb62aec97038a1102e48826b806950775e55964aeffca',
     x86_64: 'c4e5ee6d94c389fb8ad3ae77c35ae883c034dc49dd0ec1919b764cda80e9f200'
  })

  depends_on 'brotli' => :library
  depends_on 'c_ares' => :library
  depends_on 'ca_certificates' => :build
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libcyrussasl' => :executable
  depends_on 'libcyrussasl' => :library
  depends_on 'libidn2' => :library
  depends_on 'libnghttp2' => :library
  depends_on 'libnghttp3' => :library
  depends_on 'libngtcp2' => :library
  depends_on 'libpsl' => :library
  depends_on 'libssh' => :library
  depends_on 'libunistring' => :executable
  depends_on 'libunistring' => :library
  depends_on 'openldap' => :library
  depends_on 'openssl' => :library
  depends_on 'python3' => :build
  depends_on 'valgrind' => :build
  depends_on 'zlib' => :library
  depends_on 'zstd' => :library

  def self.patch
    # Get the current Mozilla CA certificates pem from
    # https://curl.se/docs/caextract.html, which is also in the
    # ca_certificates package.
    downloader 'https://curl.se/ca/cacert.pem', 'SKIP', "#{CREW_PREFIX}/etc/ssl/certs/ca-certificates.crt"
  end

  autotools_configure_options "--disable-maintainer-mode \
      --enable-ares \
      --enable-ipv6 \
      --enable-ldap \
      --enable-unix-sockets \
      --with-ca-bundle=#{CREW_PREFIX}/etc/ssl/certs/ca-certificates.crt \
      --with-ca-embed=#{CREW_PREFIX}/etc/ssl/certs/ca-certificates.crt \
      --with-ca-fallback \
      --with-ca-path=#{CREW_PREFIX}/etc/ssl/certs \
      --with-libssh \
      --with-ngtcp2 \
      --with-openssl \
      --without-gnutls \
      --without-librtmp"
end

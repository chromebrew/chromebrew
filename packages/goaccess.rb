require 'buildsystems/autotools'

class Goaccess < Autotools
  description 'GoAccess is an open source real-time web log analyzer and interactive viewer that runs in a terminal in *nix systems or through your browser.'
  homepage 'https://goaccess.io/'
  version '1.13.1'
  license 'MIT'
  compatibility 'all'
  source_url "https://tar.goaccess.io/goaccess-#{version}.tar.gz"
  source_sha256 '52d4ccaecba4d17342f5c2eb7a89f1ba23b3218289d79f598497d0b36feeeaaf'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '77bf92653b134123305e17c98e07d4b2182c9aaebf05ed1b79de36e46166264a',
     armv7l: '77bf92653b134123305e17c98e07d4b2182c9aaebf05ed1b79de36e46166264a',
       i686: '2c0c8583b5eb4e98ca923f735e3166b9790152f872f5d8420d662ba6dcb7ac00',
     x86_64: '392c8a7c663c75f2f82eaba7c4cf0d1e0a2eee131d2b67eb4e907ddf82fa3bfb'
  })

  depends_on 'geoip' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'ncurses' => :executable
  depends_on 'openssl' => :executable

  autotools_pre_configure_options "CFLAGS='-I#{CREW_PREFIX}/include/ncursesw'"

  autotools_configure_options ' \
    --enable-geoip=legacy \
    --enable-utf8 \
    --with-getline \
    --with-openssl'

  run_tests
end

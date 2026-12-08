require 'buildsystems/autotools'

class Libgcrypt < Autotools
  description 'Libgcrypt is a general purpose cryptographic library originally based on code from GnuPG.'
  homepage 'https://www.gnupg.org/related_software/libgcrypt/index.html'
  version '1.12.5'
  license 'LGPL-2.1 and MIT'
  compatibility 'all'
  source_url "https://www.gnupg.org/ftp/gcrypt/libgcrypt/libgcrypt-#{version}.tar.bz2"
  source_sha256 'e44f3071bd66b6b06b7982af42bef28001984f7ea240f9fa74b575202686cbdd'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'beeb7cecd016d48ce0c1054730172dc16599fbde730c808d5e514f0fe55888fb',
     armv7l: 'beeb7cecd016d48ce0c1054730172dc16599fbde730c808d5e514f0fe55888fb',
       i686: '86db9af70f196e9d5cfd959943281ba7806f0f7f03f0a50f1afdafcec54c909a',
     x86_64: 'fa39081adbd5544d3b5dece8ab80e9361040529d79cde6d073fccb84008d7b2b'
  })

  depends_on 'gcc_lib' # R
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libgpg_error' => :library

  autotools_configure_options '--enable-static \
      --enable-shared'
  run_tests
end

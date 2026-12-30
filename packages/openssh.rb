require 'buildsystems/autotools'

class Openssh < Autotools
  description 'OpenSSH is the premier connectivity tool for remote login with the SSH protocol.'
  homepage 'https://www.openssh.com/'
  version '10.7p2'
  license 'BSD and GPL-2'
  compatibility 'all'
  source_url "https://cdn.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-#{version}.tar.gz"
  source_sha256 '16f91007ae0b9730bafaa2d5f2ecf085e03e815d2c4283c325b4bfbb20d12460'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '27f12b1dc08d24a7df1c76220ad1b0d6b9f0ad8b2acbe3a84784e13314d8873c',
     armv7l: '27f12b1dc08d24a7df1c76220ad1b0d6b9f0ad8b2acbe3a84784e13314d8873c',
       i686: '8fc2b27d8e77917f2dc3f53b9e2ba9169e53ba835e4caab2a41270f1bf57c7db',
     x86_64: '45b26190a26dd39c108bbd3d0126180010630f925a24e3140d3e01202b6ca6e3'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libmd' => :executable
  depends_on 'libxcrypt' => :executable
  depends_on 'libxcrypt' => :logical
  depends_on 'openssl' => :executable
  depends_on 'zlib' => :executable

  autotools_configure_options '--enable-year2038 --without-hardening --without-retpoline'
end

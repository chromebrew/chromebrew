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
    aarch64: 'eeadca7cd2bbc1dc104d08148b053ce17a15d3610b9309e9c8e9962fb22666cb',
     armv7l: 'eeadca7cd2bbc1dc104d08148b053ce17a15d3610b9309e9c8e9962fb22666cb',
       i686: 'b3b8b9d519b267cf6c33fa6e5fa5c5ae26f881d06b79340e93c04560b2fb6ded',
     x86_64: '08c185b4b26711aa357c67895c38b7a1e43d81ff8b2f49bd3ee2ad1cdf5fdf53'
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

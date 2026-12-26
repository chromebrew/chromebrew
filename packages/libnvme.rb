require 'buildsystems/meson'

class Libnvme < Meson
  description 'C Library for NVM Express on Linux'
  homepage 'https://github.com/linux-nvme/libnvme'
  version '1.17.1'
  license 'LGPL-2.1+'
  compatibility 'all'
  source_url 'https://github.com/linux-nvme/libnvme.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'bced3f170037065fbefa84d41fa48b521b431f25fa70a018fdfa875eb29b3974',
     armv7l: 'bced3f170037065fbefa84d41fa48b521b431f25fa70a018fdfa875eb29b3974',
       i686: '29ad2ca77ff24a80dcbab26672c99984a1e70cdaffc3adaa5753010511d4295e',
     x86_64: '215ffba3feca73df88788783441f53db8b60dac5f199c0a5a6db7dcd38388927'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'json_c' => :library
  depends_on 'keyutils' => :library
  depends_on 'ninja' => :build
  depends_on 'openssl' => :library
  depends_on 'swig' => :build
end

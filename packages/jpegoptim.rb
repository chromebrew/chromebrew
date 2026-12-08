require 'buildsystems/autotools'

class Jpegoptim < Autotools
  description 'Utility to optimize/compress JPEG files'
  homepage 'https://github.com/tjko/jpegoptim'
  version '1.5.7'
  license 'GPL-3.0'
  compatibility 'all'
  source_url 'https://github.com/tjko/jpegoptim.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '63a38101cd667be1fb448d79d7453f529698239712ec58cd57a35c3219df80e5',
     armv7l: '63a38101cd667be1fb448d79d7453f529698239712ec58cd57a35c3219df80e5',
       i686: 'e37903af9d703f16431f03fa24e2e8adf016fa066919a0d61244135b81330703',
     x86_64: '85f40bcd2975b9534763510c0dc71c64065847cdc8793d242df0869a27e790b1'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libjpeg_turbo' => :executable
end

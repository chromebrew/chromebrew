require 'buildsystems/autotools'

class Strace < Autotools
  description 'strace is a diagnostic, debugging and instructional userspace utility for Linux.'
  homepage 'https://strace.io/'
  version '7.4'
  license 'BSD'
  compatibility 'aarch64 armv7l x86_64'
  source_url "https://strace.io/files/#{version}/strace-#{version}.tar.xz"
  source_sha256 '0f25f761009ddf1da342570ee30ebcda48306a30a88c3689aa99f7ee8f4ec2b4'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '01dffb8827a8602174f77133d7faa3d2987ca0119dea0c4bad28b48066650bd2',
     armv7l: '01dffb8827a8602174f77133d7faa3d2987ca0119dea0c4bad28b48066650bd2',
     x86_64: 'de26e9aaa914fd8cabf27a111ecd3086520e5495d2c3c8a8df3867024cceb236'
  })

  depends_on 'elfutils' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  autotools_configure_options '--disable-mpers --with-libdw --disable-gcc-Werror'
end

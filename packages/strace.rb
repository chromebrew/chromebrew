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
    aarch64: '6c4e6a521b9d4f75d515ea8c77a41d1796f32b83f99302a988c83003d64b29ed',
     armv7l: '6c4e6a521b9d4f75d515ea8c77a41d1796f32b83f99302a988c83003d64b29ed',
     x86_64: '566d4c008958e74cc4e56a2884b47dd28a046ebc2d053d717feb6ef378256969'
  })

  depends_on 'elfutils' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  autotools_configure_options '--disable-mpers --with-libdw --disable-gcc-Werror'
end

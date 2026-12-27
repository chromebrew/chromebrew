require 'buildsystems/meson'

class Dav1d < Meson
  description 'dav1d is a new AV1 cross-platform decoder, open-source, and focused on speed and correctness.'
  homepage 'https://code.videolan.org/videolan/dav1d'
  version '1.6.0'
  license 'BSD-2'
  compatibility 'all'
  source_url 'https://code.videolan.org/videolan/dav1d.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5fb83c06f55e93d7af73ad82dd30d03c04eeaec9250b5d5777a2489387bebd7d',
     armv7l: '5fb83c06f55e93d7af73ad82dd30d03c04eeaec9250b5d5777a2489387bebd7d',
       i686: 'd5499c0b0e6037bb5ed865df99706d185a6e3c1867842e3de3e9ed78b0973a52',
     x86_64: '1207dc04628199d03c5899f6c3fab0cd77d956e587175402da6cb0e1c0fae638'
  })

  depends_on 'gcc_lib' # R
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'nasm' => :build
end

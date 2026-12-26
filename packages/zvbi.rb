require 'buildsystems/autotools'

class Zvbi < Autotools
  description 'VBI capture and decoding library.'
  homepage 'https://github.com/zapping-vbi/zvbi'
  version '0.2.47'
  license 'GPL-2+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/zapping-vbi/zvbi.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ff0f042101b16e0c717aba11d8b9cfe88df0b1a19adcac0d22e650079e850ba7',
     armv7l: 'ff0f042101b16e0c717aba11d8b9cfe88df0b1a19adcac0d22e650079e850ba7',
     x86_64: 'bb3d089bb5a6af25aac63ae2ad46463e781c8e51eb07635c401a1a4bb69d5f63'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libbsd' => :executable
  depends_on 'libmd' => :library
  depends_on 'libpng' => :library
  depends_on 'libx11' => :executable
  depends_on 'libxau' => :executable
  depends_on 'libxcb' => :executable
  depends_on 'libxdmcp' => :executable
  depends_on 'zlib' => :library
end

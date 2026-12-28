# Adapted from Arch Linux squashfuse PKGBUILD at:
# https://github.com/archlinux/svntogit-packages/raw/packages/squashfuse/trunk/PKGBUILD

require 'buildsystems/autotools'

class Squashfuse < Autotools
  description 'FUSE filesystem to mount squashfs archives'
  homepage 'https://github.com/vasi/squashfuse'
  version '0.6.6'
  license 'custom'
  compatibility 'all'
  source_url 'https://github.com/vasi/squashfuse.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'cf5611447e2f893f9c1de5d8b8443bf04c008870448f4a8a00087f38326e6a4a',
     armv7l: 'cf5611447e2f893f9c1de5d8b8443bf04c008870448f4a8a00087f38326e6a4a',
       i686: 'fbdf6011623420b1daa21f494e9656e6b4b0cda4d9367d61076e13dd001b06af',
     x86_64: '97e8eb4795c38593e193e07aac51ca14cf4d7dad9ad87dbbc9b62c5570c9d3f5'
  })

  depends_on 'fuse3' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'lz4' => :library
  depends_on 'lzo' => :library
  depends_on 'xzutils' => :library
  depends_on 'zlib' => :library
  depends_on 'zstd' => :library
end

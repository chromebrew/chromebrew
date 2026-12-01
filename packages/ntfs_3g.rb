require 'buildsystems/autotools'

class Ntfs_3g < Autotools
  description 'NTFS-3G Safe Read/Write NTFS Driver'
  homepage 'https://github.com/tuxera/ntfs-3g'
  version '2026.11.30'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/tuxera/ntfs-3g.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0412086bc265f292485c11068dd8f96e0c0cd9f5394c05c3e9b70616ea24e84b',
     armv7l: '0412086bc265f292485c11068dd8f96e0c0cd9f5394c05c3e9b70616ea24e84b',
       i686: '8c0bc63bd0a0067e18017f5c8188a5eb279e80348f9999f636829624d116dfbe',
     x86_64: 'e77ee68d959ad00eea77db9984fd1994740d4d77da0a31866d0b71ac4ff53423'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'util_linux' => :executable

  autotools_configure_options "--exec-prefix=#{CREW_PREFIX} --disable-ntfs-3g"
end

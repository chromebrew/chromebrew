require 'buildsystems/autotools'

class Ntfs_3g < Autotools
  description 'NTFS-3G Safe Read/Write NTFS Driver'
  homepage 'https://github.com/tuxera/ntfs-3g'
  version '2026.12.17'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/tuxera/ntfs-3g.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c684bd050f9e8b79b3904c7c0d2163b14c0d9385b6b47fab7a1e5b086452690b',
     armv7l: 'c684bd050f9e8b79b3904c7c0d2163b14c0d9385b6b47fab7a1e5b086452690b',
       i686: 'f56f7d12b75859d5edab875ad7e9c7a55a9cb6fac4622035981043d7dad2128e',
     x86_64: '00a0e5a0b1999690478ad3f35476ae4a0d2da3d95cba88df0451a78e5c82637f'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'util_linux' => :executable

  autotools_configure_options "--exec-prefix=#{CREW_PREFIX} --disable-ntfs-3g"
end

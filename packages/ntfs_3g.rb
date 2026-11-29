require 'buildsystems/autotools'

class Ntfs_3g < Autotools
  description 'NTFS-3G Safe Read/Write NTFS Driver'
  homepage 'https://github.com/tuxera/ntfs-3g'
  version '2026.11.23'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/tuxera/ntfs-3g.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '44eada57ded38e4838b524239cf825110a727528cf2d59643d0599854e19904c',
     armv7l: '44eada57ded38e4838b524239cf825110a727528cf2d59643d0599854e19904c',
       i686: 'a39fa681cccdb421da4d67b783714ec40bc69ec428d819558b212d5c6a8f59bc',
     x86_64: 'c964ff15ccc58d67f815f67036b8e3c8740443c2bb1cfbb9b07a16bb6b65ce97'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'util_linux' => :executable

  autotools_configure_options "--exec-prefix=#{CREW_PREFIX} --disable-ntfs-3g"
end

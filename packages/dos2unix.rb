require 'package'

class Dos2unix < Package
  description 'dos2unix includes utilities to convert text files with DOS or Mac line endings to Unix line endings and vice versa.'
  homepage 'http://freecode.com/projects/dos2unix'
  version '7.5.8'
  license 'BSD-2'
  compatibility 'all'
  source_url "https://downloads.sourceforge.net/project/dos2unix/dos2unix/#{version}/dos2unix-#{version}.tar.gz"
  source_sha256 '2f45beb650f3e84c3b8ae7f284d250c270166d0e1bba5a023e1cc64e1f6c4232'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7c3ccdccd4e519db766add768e58593d0426c3e8a78472995012926f2e22bcb4',
     armv7l: '7c3ccdccd4e519db766add768e58593d0426c3e8a78472995012926f2e22bcb4',
       i686: '75c8c55f9648fdafdc7f3ad9bcab4950592e12c30bb1f45f4b73774afdd2e4f8',
     x86_64: 'ec99ad1e2cef68fc5307fbf4f253d6b73800d1d49285642b763c334ea4f53fbe'
  })

  depends_on 'gettext' => :build
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  def self.build
    system 'make'
  end

  def self.install
    FileUtils.install 'dos2unix', "#{CREW_DEST_PREFIX}/bin/dos2unix", mode: 0o755
    FileUtils.install 'mac2unix', "#{CREW_DEST_PREFIX}/bin/mac2unix", mode: 0o755
    FileUtils.install 'unix2dos', "#{CREW_DEST_PREFIX}/bin/unix2dos", mode: 0o755
    FileUtils.install 'unix2mac', "#{CREW_DEST_PREFIX}/bin/unix2mac", mode: 0o755
  end
end

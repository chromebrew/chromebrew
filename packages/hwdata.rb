# Adapted from Arch Linux hwdata PKGBUILD at:
# https://github.com/archlinux/svntogit-packages/raw/packages/hwdata/trunk/PKGBUILD

require 'buildsystems/autotools'

class Hwdata < Autotools
  description 'hardware identification databases'
  homepage 'https://github.com/vcrhonek/hwdata'
  version '0.414'
  license 'GPL2'
  compatibility 'all'
  source_url 'https://github.com/vcrhonek/hwdata.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c0c65f5f948bace81e74c419e23bb016067e1349ce021116f177f77d35c771c8',
     armv7l: 'c0c65f5f948bace81e74c419e23bb016067e1349ce021116f177f77d35c771c8',
       i686: 'c5e40de974aeb34b57f2b1896f432c90e7210ef5787adb905921f8ed9d66a913',
     x86_64: '1e52a220039a3da01d4d0b9a2003d82165bba3f7d41746b65dde401d08f34cf7'
  })

  def self.patch
    system "sed -i 's,$(DESTDIR)$(datadir)/pkgconfig,$(DESTDIR)$(libdir)/pkgconfig,g' Makefile"
  end

  autotools_configure_options "--datadir=#{CREW_PREFIX}/share --disable-blacklist"
end

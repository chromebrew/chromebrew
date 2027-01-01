require 'buildsystems/meson'

class Xorg_proto < Meson
  description 'The xorgproto package provides the header files required to build the X Window system, and to allow other applications to build against the installed X Window system.'
  homepage 'https://www.x.org/wiki/'
  version '2026.2'
  license 'MIT'
  compatibility 'all'
  source_url 'https://gitlab.freedesktop.org/xorg/proto/xorgproto.git'
  git_hashtag "xorgproto-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'cc486599af9688b442addbedf8138d283c88cb84379ebfb9b4440c1264d48101',
     armv7l: 'cc486599af9688b442addbedf8138d283c88cb84379ebfb9b4440c1264d48101',
       i686: '13d4a338f68ec442dc32596b70a406f0c34e48b54ea08166f9aff03e7d2e47e2',
     x86_64: 'a860a9932228d4bbcec71269b4dc5a6cb9a1592e0d82fd535d02cacdc47c55b3'
  })

  # This is needed to provide the deprecated printproto specifications required to build libxp, which is itself deprecated.
  meson_options '-Dlegacy=true'

  def self.postbuild
    # Remove file that is included with libx11.
    FileUtils.rm "#{CREW_DEST_PREFIX}/include/X11/extensions/XKBgeom.h"
  end
end

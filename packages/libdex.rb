# Adapted from Arch Linux libdex PKGBUILD at:
# https://github.com/archlinux/svntogit-packages/raw/packages/libdex/trunk/PKGBUILD

require 'buildsystems/meson'

class Libdex < Meson
  description 'A library supporting Deferred Execution'
  homepage 'https://gitlab.gnome.org/chergert/libdex'
  version '1.2.1'
  license 'LGPL'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.gnome.org/chergert/libdex.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4d24469e5420e7c5a87f689234b02a740a954b51e6a3d9c2bd90bb03a657bf32',
     armv7l: '4d24469e5420e7c5a87f689234b02a740a954b51e6a3d9c2bd90bb03a657bf32',
     x86_64: 'be03d14909b6e3f8db8acccefe3203337718a6549a1a436109beb15496d280cf'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'glib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gobject_introspection' => :build

  meson_options '-Dexamples=false \
                 -Dtests=false \
                 -Dvapi=false'
end

require 'buildsystems/meson'

class Glib < Meson
  description 'GLib provides the core application building blocks for libraries and applications written in C.'
  homepage 'https://developer.gnome.org/glib'
  version '2.90.3'
  license 'LGPL-2.1'
  compatibility 'all'
  source_url 'https://gitlab.gnome.org/GNOME/glib.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'bc01afb094844fe2921c43e9896e332642924e63c69c0e7d45cb2042415315ed',
     armv7l: 'bc01afb094844fe2921c43e9896e332642924e63c69c0e7d45cb2042415315ed',
       i686: '3651f0362926b7ea7d567d95494df530f503fd939d7f7df0278e6554a8486870',
     x86_64: 'a4acb646f537114dfafb648a17663b66b079be0d547e0fa6ff1a49ad9e3baa1d'
  })

  depends_on 'elfutils' => :executable
  depends_on 'gcc_lib' => :library
  depends_on 'glib_stub' => :build
  depends_on 'gobject_introspection' => :build
  depends_on 'libffi' => :library
  depends_on 'pcre2' => :library
  depends_on 'py3_pygments' => :build
  depends_on 'shared_mime_info' => :logical
  depends_on 'util_linux' => :library
  depends_on 'zlib' => :library

  conflicts_ok # Conflicts with glib_stub.
  gnome
  no_strip if %w[aarch64 armv7l].include? ARCH

  meson_options '-Dglib_debug=disabled \
    -Dselinux=disabled \
    -Dsysprof=disabled \
    -Dman-pages=disabled \
    -Dtests=false'
end

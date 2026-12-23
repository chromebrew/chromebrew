require 'buildsystems/meson'

class Gspell < Meson
  description 'a flexible API to implement the spell checking in a GTK+ application'
  homepage 'https://wiki.gnome.org/Projects/gspell'
  version "1.14.6-#{CREW_ICU_VER}"
  license 'LGPL-2.1+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.gnome.org/GNOME/gspell.git'
  git_hashtag version.split('-').first
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2a760316c1dfc01cf2159c484f0091d06c7a6f00cd33d22307fa7977e4af0615',
     armv7l: '2a760316c1dfc01cf2159c484f0091d06c7a6f00cd33d22307fa7977e4af0615',
     x86_64: '70b7b31ad9fcf219bd561757a1ebc2eca36bd09c530e6855a929b126e1efebd2'
  })

  depends_on 'aspell' => :build
  depends_on 'autoconf_archive' => :build
  depends_on 'enchant' => :library
  depends_on 'gcc_lib' => :build
  depends_on 'glib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gobject_introspection' => :build
  depends_on 'graphite' => :build
  depends_on 'gtk3' => :library
  depends_on 'hunspell' => :logical
  depends_on 'icu4c' => :library
  depends_on 'iso_codes' => :build
  depends_on 'libxml2' => :build
  depends_on 'llvm_lib' => :build
  depends_on 'ncurses' => :build
  depends_on 'pango' => :library
  depends_on 'vala' => :build

  gnome

  meson_options '-Dgobject_introspection=true \
                 -Dgtk_doc=false \
                 -Dtests=false \
                 -Dvapi=true'
end

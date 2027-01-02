require 'buildsystems/meson'

class Gnome_text_editor < Meson
  description 'GNOME Text Editor'
  homepage 'https://gitlab.gnome.org/GNOME/gnome-text-editor'
  version '51.1'
  license 'GPL-3'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.gnome.org/GNOME/gnome-text-editor.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5ded1a738cb2b676d1620d27f8140682e4848cbdd22115767c18c8bde2bc27fe',
     armv7l: '5ded1a738cb2b676d1620d27f8140682e4848cbdd22115767c18c8bde2bc27fe',
     x86_64: 'b82bde0495794f9cf3c442e3650eac063a0affe58ae608fe7261b57b7cc29eef'
  })

  depends_on 'desktop_file_utils' => :build
  depends_on 'editorconfig_core_c' => :executable
  depends_on 'gcc_lib' # R
  depends_on 'glib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'gobject_introspection' => :build
  depends_on 'gspell' => :build
  depends_on 'gtk4' => :executable
  depends_on 'gtk_doc' => :build
  depends_on 'gtksourceview_5' => :executable
  depends_on 'ibus' => :build
  depends_on 'libadwaita' => :executable
  depends_on 'libpeas' => :build
  depends_on 'libspelling' => :executable
  depends_on 'pango' => :executable
  depends_on 'pcre' => :build
  depends_on 'py3_pygobject' => :build
  depends_on 'sassc' => :build
  depends_on 'vala' => :build
  depends_on 'yelp_tools' => :build

  gnome
end

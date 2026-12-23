require 'buildsystems/meson'

class Libpeas2 < Meson
  description 'A GObject plugins library'
  homepage 'https://gitlab.gnome.org/GNOME/libpeas'
  version '2.2.1'
  license 'LGPL-2.1+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.gnome.org/GNOME/libpeas.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'd33622c251aa302379e968cd9390a1e428774064b81c03e51575e56a1abe4fd8',
     armv7l: 'd33622c251aa302379e968cd9390a1e428774064b81c03e51575e56a1abe4fd8',
     x86_64: '35e04ce94d1bac84c58827630e701ed065a5ba59087d6209b650c7016428d791'
  })

  depends_on 'gcc_lib' => :library
  depends_on 'gjs' => :library
  depends_on 'glib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gobject_introspection' => :build
  depends_on 'gtk_doc' => :build
  depends_on 'js115' => :library
  depends_on 'js140' => :library
  depends_on 'luajit' => :library
  depends_on 'luajit_lgi' => :build
  depends_on 'py3_gi_docgen' => :build
  depends_on 'py3_pygobject' => :build
  depends_on 'python3' => :library
  depends_on 'vala' => :build

  gnome

  meson_options '-Dintrospection=true -Dvapi=true'
end

require 'buildsystems/meson'

class Gtk_vnc < Meson
  description 'VNC viewer widget for GTK'
  homepage 'https://wiki.gnome.org/Projects/gtk-vnc'
  version '1.6.1'
  license 'LGPL-2.1+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.gnome.org/GNOME/gtk-vnc.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'db7636d95809ba82078d54b321ad21a390ad457f97dff9594a40cd162df5c57a',
     armv7l: 'db7636d95809ba82078d54b321ad21a390ad457f97dff9594a40cd162df5c57a',
     x86_64: 'dba7430348a4ac65f1d3f3eaba6eabdf274ddc23a55dee08bcc0c31f7737ba55'
  })

  depends_on 'cairo' => :library
  depends_on 'gcc_lib' => :library
  depends_on 'gdk_pixbuf' => :library
  depends_on 'glib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gmp' => :library
  depends_on 'gnutls' => :library
  depends_on 'gobject_introspection' => :library
  depends_on 'gtk3' => :library
  depends_on 'harfbuzz' => :library
  depends_on 'libcyrussasl' => :library
  depends_on 'libgcrypt' => :library
  depends_on 'libx11' => :library
  depends_on 'pulseaudio' => :library
  depends_on 'py3_gi_docgen' => :build
  depends_on 'zlib' => :library

  gnome
end

require 'buildsystems/meson'

class Gtk_doc < Meson
  description 'Documentation tool for public library API'
  homepage 'https://www.gtk.org/gtk-doc/'
  version '1.37.1'
  license 'GPL-2 and FDL-1.1'
  compatibility 'all'
  source_url 'https://gitlab.gnome.org/GNOME/gtk-doc.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6c43cc4253a3c887efd51e6050397ad06f52fe5c2dba7eb88573bd8500150e55',
     armv7l: '6c43cc4253a3c887efd51e6050397ad06f52fe5c2dba7eb88573bd8500150e55',
       i686: 'caab77019a8570bf86c8b00fc290f3649881c15b84fcf3a8325641c42c21aca7',
     x86_64: '30b7250ecd56e77c0ffb3085c7d91bfc951861530d04e6e481a9d85e56553735'
  })

  depends_on 'docbook_xml' => :build
  depends_on 'glib' => :build
  depends_on 'libxslt' => :build
  depends_on 'py3_itstool' => :build
  depends_on 'py3_parameterized' => :build
  depends_on 'py3_pygments' => :build

  gnome
end

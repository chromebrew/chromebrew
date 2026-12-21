require 'buildsystems/meson'

class Accountsservice < Meson
  description 'D-Bus service for accessing the list of user accounts and information attached to those accounts.'
  homepage 'https://wiki.freedesktop.org/Software/AccountsService/'
  version '26.27.3'
  license 'GPLv3'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://gitlab.freedesktop.org/accountsservice/accountsservice.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3895ca2a1fb1433cb5aff54eb8cccc55d09205a9d7af3b7fcc98e878a7aace19',
     armv7l: '3895ca2a1fb1433cb5aff54eb8cccc55d09205a9d7af3b7fcc98e878a7aace19',
     x86_64: '1bd54fa8eaeaf72a12172bcbe49d17bdbd15de03d67f13b96a5afc56fd618f7a'
  })

  depends_on 'dbus' => :library
  depends_on 'elogind' => :library
  depends_on 'glib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gobject_introspection'
  depends_on 'json_c' => :executable
  depends_on 'libxcrypt' => :library
  depends_on 'polkit' => :executable
  depends_on 'vala' => :library

  meson_options '-Dtests=false -Delogind=true -Dsystemdsystemunitdir=no'
end

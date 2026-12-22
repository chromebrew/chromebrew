require 'buildsystems/autotools'

class Gmime < Autotools
  description 'GMime is a powerful MIME (Multipurpose Internet Mail Extension) utility library. It is meant for creating, editing, and parsing MIME messages and structures.'
  homepage 'https://developer.gnome.org/gmime/'
  version '3.2.16'
  license 'LGPL-2.1+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/jstedfast/gmime.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '5e60d31ba3ac6e47edfc7cdd2708f17195efe79d600cf25bbcbd412a5b4f7445',
     armv7l: '5e60d31ba3ac6e47edfc7cdd2708f17195efe79d600cf25bbcbd412a5b4f7445',
     x86_64: '4a61a5e912a5ade9f855d7b9f84fd840d359fe4ea66228647d2c47594f6da95d'
  })

  depends_on 'glib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'gobject_introspection' => :library
  depends_on 'gpgme' => :library
  depends_on 'libassuan' => :library
  depends_on 'libgpg_error' => :library
  depends_on 'libidn2' => :library
  depends_on 'libunistring' => :library
  depends_on 'vala' => :build
  depends_on 'zlib' => :library

  gnome

  def self.patch
    # Fix autogen.sh to support the latest versions.
    automake_ver = `automake --version | head -1 | cut -d' ' -f4`.chomp
    libtool_ver = `libtool --version | head -1 | cut -d' ' -f4`.chomp
    system "sed -i 's,2\\.5\\*),#{libtool_ver}),' autogen.sh"
    system "sed -i 's,1\\.18,#{automake_ver},' autogen.sh"
  end
end

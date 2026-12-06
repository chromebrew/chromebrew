require 'package'

class Jack < Package
  description 'JACK (JACK Audio Connection Kit) refers to an API that provides a basic infrastructure for audio applications to communicate with each other and with audio hardware.'
  homepage 'https://jackaudio.org/'
  version '1795946'
  license 'GPL-2+'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/jackaudio/jack2.git'
  git_hashtag '17959465a722225a36a8b612aed26764036f258e'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ba1fef71bdb66e521f017e8e37f15dfec48eef73bbbeb067d67fb9d503c5b056',
     armv7l: 'ba1fef71bdb66e521f017e8e37f15dfec48eef73bbbeb067d67fb9d503c5b056',
     x86_64: 'c98e373a0a1b02e6aa2b07a18c3ca114939c3ef7792d07a99a11312d89657322'
  })

  depends_on 'alsa_lib' => :library
  depends_on 'dbus' => :executable
  depends_on 'expat' => :executable
  depends_on 'gcc_lib' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libdb' => :library
  depends_on 'opus' => :library
  depends_on 'py3_dbus_python' => :library

  def self.patch
    # Set the correct python executable path.
    system "sed -i 's,/usr/bin,#{CREW_PREFIX}/bin,' waf"
    system "sed -i 's,/usr/bin,#{CREW_PREFIX}/bin,' dbus/jack_control"
  end

  def self.build
    system "./waf configure \
      --dbus \
      --classic \
      --db=yes \
      --alsa=yes \
      --autostart=none \
      --prefix=#{CREW_PREFIX} \
      --libdir=#{CREW_LIB_PREFIX}"
    system './waf build'
  end

  def self.install
    system "./waf install --destdir=#{CREW_DEST_DIR}"
  end
end

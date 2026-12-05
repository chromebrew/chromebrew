require 'package'

class Man_db < Package
  description 'mandb is used to initialize or manually update index database caches that are usually maintained by man.'
  homepage 'https://man-db.nongnu.org/'
  version '2.13.3'
  license 'GPL-3'
  compatibility 'all'
  source_url 'https://gitlab.com/man-db/man-db.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '48279f19e159f5f1126214f6d4bb543395f4cc2ce2c5e8368152176b638cb1fa',
     armv7l: '48279f19e159f5f1126214f6d4bb543395f4cc2ce2c5e8368152176b638cb1fa',
       i686: '48d1405ed1261ec16cb7127375ef5f1c8919ad14828c713547fd87ee06a8ad3c',
     x86_64: '7092164ce3ce62dc8a46b0f0e9bc94a17405a112fd74a9b4a1f6507d3cc02470'
  })

  no_fhs

  depends_on 'gcc_lib' => :library
  depends_on 'gdbm' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'groff' => :logical
  depends_on 'libpipeline' => :executable
  depends_on 'libpipeline' => :library
  depends_on 'libseccomp' => :library
  depends_on 'wget2' => :build
  depends_on 'zlib' => :executable
  depends_on 'zlib' => :library

  def self.patch
    system "for f in $(grep -lr '/usr/local' | xargs); do sed -i 's,/usr/local,#{CREW_PREFIX},g' $f; done"
    system "for f in $(grep -lr '/usr/man' | xargs); do sed -i 's,/usr/man,#{CREW_PREFIX}/share/man,g' $f; done"
    system "for f in $(grep -lr '/usr/share/man' | xargs); do sed -i 's,/usr/share/man,#{CREW_PREFIX}/share/man,g' $f; done"
    system "for f in $(grep -lr '/var/cache/man' | xargs); do sed -i 's,/var/cache/man,#{CREW_PREFIX}/cache/man,g' $f; done"
  end

  def self.build
    # we can't write to /usr/lib/tmpfiles.d
    # we can't create the user 'man'
    # the pager is not at the default location
    system './bootstrap'
    year2038 = ARCH.eql?('x86_64') ? '' : ' --disable-year2038'
    options = CREW_CONFIGURE_OPTIONS + year2038
    system "./configure #{options} \
      --disable-cache-owner \
      --disable-setuid \
      --enable-automatic-create \
      --enable-static \
      --with-bzip2=bzip2 \
      --with-compress=compress \
      --with-lzip=lzip \
      --with-lzma=lzma \
      --without-libiconv-prefix \
      --with-systemdtmpfilesdir=#{CREW_PREFIX}/etc/tmpfiles.d \
      --with-xz=xz \
      --with-zstd=zstd"
    system 'make'
  end

  def self.install
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/cache/man"
    system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
  end

  def self.postinstall
    ExitMessage.add <<~EOM

      Starting backgrounded mandb cache rebuild. This will be logged to #{CREW_PREFIX}/var/log/man-db-rebuild.log.
      (Errors from this can either be ignored or reported upstream to the relevant package maintainers.)
    EOM
    # See https://gitlab.com/man-db/man-db/-/issues/4
    # Also https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1003089
    FileUtils.mkdir_p "#{CREW_PREFIX}/var/log"
    system "MANPATH='' MAN_DISABLE_SECCOMP=1 nice -n 20 mandb -C #{CREW_PREFIX}/etc/man_db.conf -psc &> #{CREW_PREFIX}/var/log/man-db-rebuild.log &", exception: false
  end
end

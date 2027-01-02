require 'package'

class Eventstat < Package
  description 'Eventstat periodically dumps out the current kernel event state.'
  homepage 'https://github.com/ColinIanKing/eventstat'
  version '0.06.01'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/ColinIanKing/eventstat.git'
  git_hashtag "V#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'cf1e22ce1298a757bd2248bb79ba46357b181d5ea292577d414c6f893374ab0f',
     armv7l: 'cf1e22ce1298a757bd2248bb79ba46357b181d5ea292577d414c6f893374ab0f',
       i686: '9ba3107eb29327644eaf7dedc593a24cbaad0d73e12c68a89312b43975903f3e',
     x86_64: '80c014a87bd931d5221082374eb12508c27858bebb7853760a308020a5236384'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'ncurses' => :executable

  print_source_bashrc

  def self.build
    system "CPPFLAGS=-I#{CREW_PREFIX}/include/ncursesw make"
  end

  def self.install
    system 'make',
           "PREFIX=#{CREW_PREFIX}",
           "DESTDIR=#{CREW_DEST_DIR}",
           "BINDIR=#{CREW_PREFIX}/bin",
           "MANDIR=#{CREW_MAN_PREFIX}/man8",
           "BASHDIR=#{CREW_PREFIX}/etc/bash.d",
           'install'
  end
end

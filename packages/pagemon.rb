require 'package'

class Pagemon < Package
  description 'Pagemon is an interactive memory/page monitoring tool allowing one to browse the memory map of an active running process.'
  homepage 'https://github.com/ColinIanKing/pagemon'
  version '0.02.07'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/ColinIanKing/pagemon.git'
  git_hashtag "V#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '213fb3be5521337f6d0fa2e67fceabecacf38fb3e9215f5736f4ad5c3ba8bda4',
     armv7l: '213fb3be5521337f6d0fa2e67fceabecacf38fb3e9215f5736f4ad5c3ba8bda4',
       i686: 'aafafd1aeee12aa46690df747c87688386def8d097b3b9fc6d951aa8868bd67d',
     x86_64: '7ea9b3a08215691b7b357734749ab515bc1d4ba2611211e2a0b5548699df32b2'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'ncurses' => :executable

  print_source_bashrc

  def self.patch
    system "sed -i 's,/usr,#{CREW_PREFIX},g' Makefile"
    system "sed -i 's,<ncurses.h>,<#{CREW_PREFIX}/include/ncursesw/ncurses.h>,' pagemon.c"
  end

  def self.build
    system 'make'
    File.write '10-pagemon', <<~EOF
      #!/bin/bash
      source #{CREW_PREFIX}/share/bash-completion/completions/pagemon
    EOF
  end

  def self.install
    system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
    FileUtils.install '10-pagemon', "#{CREW_DEST_PREFIX}/etc/bash.d/10-pagemon"
  end
end

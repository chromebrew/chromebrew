require 'buildsystems/autotools'

class Smemstat < Autotools
  description 'Smemstat reports the physical memory usage taking into consideration shared memory.'
  homepage 'https://github.com/ColinIanKing/smemstat'
  version '0.02.14'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/ColinIanKing/smemstat.git'
  git_hashtag "V#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c4f6648d01991096dcca10c75a83fa05d61a24cd829733fe8d58a5e03a5e7a92',
     armv7l: 'c4f6648d01991096dcca10c75a83fa05d61a24cd829733fe8d58a5e03a5e7a92',
       i686: '4da5d8104708f52a436f4b5c7849ed009036c3f20f2c715ad2203a307b44d339',
     x86_64: '978b159950132432a52b634fa9d302e7cca4de1c1c8081ba1e89426aa6991474'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'ncurses' => :executable

  def self.patch
    system "sed -i 's,/usr,#{CREW_PREFIX},g' Makefile"
    system "sed -i '/^CFLAGS += -Wall/s/$/ -I\\/usr\\/local\\/include\\/ncurses/' Makefile"
  end

  autotools_skip_configure
end

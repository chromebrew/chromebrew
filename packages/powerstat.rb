require 'package'

class Powerstat < Package
  description 'Powerstat measures the power consumption of a laptop using the ACPI battery information.'
  homepage 'https://github.com/ColinIanKing/powerstat'
  version '0.04.07'
  license 'GPL-2+'
  compatibility 'all'
  source_url 'https://github.com/ColinIanKing/powerstat.git'
  git_hashtag "V#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c7ff62f771eaa474194f2728a1aafdf081e8d9cb914fc8b55380c2754a361e5b',
     armv7l: 'c7ff62f771eaa474194f2728a1aafdf081e8d9cb914fc8b55380c2754a361e5b',
       i686: 'b3d19f6b4182dc7eaea90a5520d245f6dd55c26c0070d90d494902e1f6556f2d',
     x86_64: '05c220f6e7231b94e7df20ea8432d1568e61fc3f1b49f6b6b02c05714e8b7d37'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable

  def self.build
    system "sed -i 's,/usr,#{CREW_PREFIX},g' Makefile"
    system 'make'
  end

  def self.install
    system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
  end
end

require 'package'

class Perl_date_manip < Package
  description 'Date::Manip - Date manipulation routines'
  homepage 'https://metacpan.org/pod/Date::Manip'
  version "7.01-#{CREW_PERL_VER}"
  license 'GPL-1+ or Artistic'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/S/SB/SBECK/Date-Manip-#{version.split('-')[0]}.tar.gz"
  source_sha256 'f08a6e49b7ae3541510d5911fe1f4611e548202fb07bbea246fc142ce5736bc4'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'eb92f73c1457ee5e62fab07be69425dfd05fe51de74618bfe2b152b6966580bf',
     armv7l: 'eb92f73c1457ee5e62fab07be69425dfd05fe51de74618bfe2b152b6966580bf',
       i686: 'facad2f480540c9f80c5a54e1b78765f7cc205e07a5b26886cd0436915fd9b2e',
     x86_64: '33da611958c20bd4e157ceea4c76aeffd41133c7e73930550df6eba47dd92d8b'
  })

  def self.prebuild
    system 'perl', 'Makefile.PL'
    system "sed -i 's,/usr/local,#{CREW_PREFIX},g' Makefile"
  end

  def self.build
    system 'make'
  end

  def self.install
    system 'make', "DESTDIR=#{CREW_DEST_DIR}", 'install'
  end
end

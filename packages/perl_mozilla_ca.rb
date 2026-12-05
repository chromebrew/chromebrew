require 'package'

class Perl_mozilla_ca < Package
  description "Mozilla::CA - Mozilla's CA cert bundle in PEM format"
  homepage 'https://metacpan.org/pod/Mozilla::CA'
  version "20261204-#{CREW_PERL_VER}"
  license 'GPL2'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/L/LW/LWP/Mozilla-CA-#{version.split('-')[0]}.tar.gz"
  source_sha256 'f945bd61c5188c36587981d89884f3c4d0e77f5eba759372da405eae71755966'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'c7c90fdff0fbadfd59d57d104ef45e6ed869c18c08c97764aae15b204077baeb',
     armv7l: 'c7c90fdff0fbadfd59d57d104ef45e6ed869c18c08c97764aae15b204077baeb',
       i686: 'c930a72dfe18f9e1023c22d7214443a75677707d589c0bc3d3044c9cbb492029',
     x86_64: '71d9116db41cb68364e93b182539347a134b3e701634d5bdd339d23fdca919c7'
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

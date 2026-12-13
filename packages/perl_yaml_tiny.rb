require 'package'

class Perl_yaml_tiny < Package
  description 'YAML::Tiny - Read/Write YAML files with as little code as possible'
  homepage 'https://metacpan.org/pod/YAML::Tiny'
  version "1.78-#{CREW_PERL_VER}"
  license 'GPL-1+ or Artistic'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/E/ET/ETHER/YAML-Tiny-#{version.split('-')[0]}.tar.gz"
  source_sha256 'b6675c2a8a07bc0e82e3b2626ceb17b55e1329f29802de7a5149dd26ab189eee'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '2bc820ddb26f2cdec810ccfb476da334ee79ad0a29a94ffdc0d7cd6b2023757b',
     armv7l: '2bc820ddb26f2cdec810ccfb476da334ee79ad0a29a94ffdc0d7cd6b2023757b',
       i686: '468a795e2ad2acf88954daf8f798557fc01fdb4585bbe106f9f16ea5d98f01c0',
     x86_64: 'eaf2c4e35f54468248aa8c19b6498eef320712d6d90a595a16e74a065ec6a365'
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

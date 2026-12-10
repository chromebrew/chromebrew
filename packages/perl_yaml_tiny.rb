require 'package'

class Perl_yaml_tiny < Package
  description 'YAML::Tiny - Read/Write YAML files with as little code as possible'
  homepage 'https://metacpan.org/pod/YAML::Tiny'
  version "1.77-#{CREW_PERL_VER}"
  license 'GPL-1+ or Artistic'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/E/ET/ETHER/YAML-Tiny-#{version.split('-')[0]}.tar.gz"
  source_sha256 'be2be7de3eacc14a384958ea43a23366985447a5a47c5b4294c452771df1f7a3'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'ee77976113980a6ef3357a8e0ad38939d558b31dafb458b73c495a361d449413',
     armv7l: 'ee77976113980a6ef3357a8e0ad38939d558b31dafb458b73c495a361d449413',
       i686: 'd2dc5ed0323678477b642943e78e6b3251bda7db350bd3ccb1430348f2e38bec',
     x86_64: '0abe27b98f106ed61901a4a92d7cfb93fa3c48aff6ce4b09b5ea512a5ff5a449'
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

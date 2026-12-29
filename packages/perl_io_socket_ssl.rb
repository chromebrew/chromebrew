require 'buildsystems/perl'

class Perl_io_socket_ssl < PERL
  description 'IO::Socket::SSL - SSL sockets with IO::Socket interface'
  homepage 'https://metacpan.org/pod/IO::Socket::SSL'
  version "2.100-#{CREW_PERL_VER}"
  license 'GPL-1+ or Artistic'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/S/SU/SULLR/IO-Socket-SSL-#{version.split('-')[0]}.tar.gz"
  source_sha256 '7393c161e1b0195b4a7512527f901f78796a057e5e62abefa9c551ba8eeb9273'

  depends_on 'perl_net_ssleay' => :build
  depends_on 'perl_mozilla_ca' => :build

  no_compile_needed
end

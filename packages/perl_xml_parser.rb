require 'buildsystems/perl'

class Perl_xml_parser < PERL
  description 'Perl XML::Parser - A perl module for parsing XML documents'
  homepage 'https://metacpan.org/pod/XML::Parser'
  version "2.61-#{CREW_PERL_VER}"
  license 'GPL-1+ or Artistic'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/T/TO/TODDR/XML-Parser-#{version.split('-').first}.tar.gz"
  source_sha256 'd9ff14ec95b1437c28e98767a5999d294f5e37f07447b72c0932d30ab1e74311'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '0e5bc6801b893ebc56432fcb8831e0efd6555e004a8b0e6581794b95dc2e931a',
     armv7l: '0e5bc6801b893ebc56432fcb8831e0efd6555e004a8b0e6581794b95dc2e931a',
       i686: 'dcbbc9fb1b50ea428deca992d53a2b251bdfbe5bff31f5e9d13ba88a031d3572',
     x86_64: '88cfe1ff703c529a1ecee5923e765b6a3f044d9deec638195f9673a5aba8d8db'
  })

  depends_on 'expat' => :library
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'perl' => :logical
  depends_on 'perl_class_inspector' => :executable
  depends_on 'perl_file_sharedir' => :executable
  depends_on 'perl_file_sharedir_install' => :executable

  conflicts_ok # conflicts with perl_date_format
end

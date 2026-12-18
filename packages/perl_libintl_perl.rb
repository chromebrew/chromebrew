require 'buildsystems/perl'

class Perl_libintl_perl < PERL
  description 'Internationalization library for Perl that aims to be compatible with the Uniforum message translations system as implemented for example in GNU gettext'
  homepage 'https://metacpan.org/dist/libintl-perl'
  version "1.38-#{CREW_PERL_VER}"
  license 'GPL-1+ or Artistic'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/G/GU/GUIDO/libintl-perl-#{version.split('-').first}.tar.gz"
  source_sha256 '13bb091d6377bef16e587ec96a3b6c6c7e4f4b531367effb6bf5daa8bf0dd554'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '114ab02aad769a28897a79dfdb58b5c78f7ebc0712b09bab28cd8de6fc006c4d',
     armv7l: '114ab02aad769a28897a79dfdb58b5c78f7ebc0712b09bab28cd8de6fc006c4d',
       i686: '3ded392f3d00df535b7799881a7c7e432b23c8e661fb25d627612c6cce44e7c9',
     x86_64: 'e6b580f4f4af501f155bb0048811e22ee3d3253596dfce776c64d0b052280fc7'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'libiconv' => :library
  depends_on 'perl' => :logical

  conflicts_ok # conflicts with replaced perl_locale_messages.
end

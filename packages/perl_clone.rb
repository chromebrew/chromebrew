require 'buildsystems/perl'

class Perl_clone < PERL
  description 'Recursively copy Perl datatypes'
  homepage 'https://metacpan.org/pod/Clone'
  version "0.53-#{CREW_PERL_VER}"
  license 'GPL-1+ or Artistic'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/A/AT/ATOOMIC/Clone-#{version.split('-')[0]}.tar.gz"
  source_sha256 '2ca900d6806fa5df15d3a90cfe4c3551378cc6789fb272d51a8e5d527c89ea26'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '7e9cb59d05cd000f690b36421b03962642c6215de9894fb1a7f9123cd878e399',
     armv7l: '7e9cb59d05cd000f690b36421b03962642c6215de9894fb1a7f9123cd878e399',
       i686: '7b99b578ce582c46cb6da52e99a3a790794ee8c506eb33532f9879bf85540faa',
     x86_64: 'cdda82aac6ebd4879fbfe1a7baa8ad1c22759ce6d597ee05b033fa0e38e74dd8'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'perl' => :logical
end

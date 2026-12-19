require 'buildsystems/perl'

class Perl_net_ssleay < PERL
  description 'Net::SSLeay - Perl bindings for OpenSSL and LibreSSL'
  homepage 'https://metacpan.org/pod/Net::SSLeay'
  version "1.98-#{CREW_PERL_VER}"
  license 'BSD'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/C/CH/CHRISN/Net-SSLeay-#{version.split('-')[0]}.tar.gz"
  source_sha256 '72c438275fe298494b057d4cf7d15832d24a4f3360d8511083b835de64d21401'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '60d9e2a0f288059095feb5a645b09f106a2ca600f6ce45b24a617ac018d96ff6',
     armv7l: '60d9e2a0f288059095feb5a645b09f106a2ca600f6ce45b24a617ac018d96ff6',
       i686: 'ac7b9947d4a1527550198419fe64d18ea010f048c97a7aa57279ff1c70e63b5b',
     x86_64: 'f3aaae91c639543cec3cd40c32cc3ecce234a5215eba22e72ef460adf9c5b9fb'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
  depends_on 'perl' => :logical
  depends_on 'zlib' => :library
end

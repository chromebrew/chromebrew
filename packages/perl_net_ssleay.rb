require 'buildsystems/perl'

class Perl_net_ssleay < PERL
  description 'Net::SSLeay - Perl bindings for OpenSSL and LibreSSL'
  homepage 'https://metacpan.org/pod/Net::SSLeay'
  version "2.00-#{CREW_PERL_VER}"
  license 'BSD'
  compatibility 'all'
  source_url "https://cpan.metacpan.org/authors/id/C/CH/CHRISN/Net-SSLeay-#{version.split('-')[0]}.tar.gz"
  source_sha256 '627696f75665d85f6ad0a1b46bbe1e2aec0d4e6a194d9b7168c81f477df8923f'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '6ccbeb3a362f5686579abc9908ee5d2b6de1dbe8e2dafd7d9f2bcd1aed049254',
     armv7l: '6ccbeb3a362f5686579abc9908ee5d2b6de1dbe8e2dafd7d9f2bcd1aed049254',
       i686: '737a014ecec9904f7750185ff8fd755a4efe0a6f1b18ea116bf9c5e02d146c61',
     x86_64: '7e50c685737d672abcba4aebb5a5f987778cb0218d1deacfa2022898bf5fcd5b'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
  depends_on 'perl' => :logical
  depends_on 'zlib' => :library
end

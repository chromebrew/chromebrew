require 'buildsystems/autotools'

class Krb5 < Autotools
  description 'Kerberos is a network authentication protocol.'
  homepage 'https://web.mit.edu/kerberos/'
  version '1.22.5-final'
  license 'openafs-krb5-a, BSD, MIT, OPENLDAP, BSD-2, HPND, BSD-4, ISC, RSA, CC-BY-SA-3.0 and BSD-2 or GPL-2+ )'
  compatibility 'all'
  source_url "https://web.mit.edu/kerberos/dist/krb5/#{version.gsub('-final', '').sub(/\.\d+$/, '')}/krb5-#{version.gsub('-final', '')}.tar.gz"
  source_sha256 'b46a99a5e56ea8f027e9315dd0a149f37b72257d56c61d415d6293d43674f43d'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'bd34fbd5929c42ad5559078d61613b8e9d0976866142d35ad3073cf055959d0a',
     armv7l: 'bd34fbd5929c42ad5559078d61613b8e9d0976866142d35ad3073cf055959d0a',
       i686: '00f87a4e271b7fb434719dcfd2f194d9689fbf3cc225933661f399926c078a02',
     x86_64: 'ba6a2795878db35f844f68d80dbbb4c2357eafdc4089ebf6e5ada6eac34fe7ac'
  })

  depends_on 'ccache' => :build
  depends_on 'e2fsprogs' => :library
  depends_on 'gcc_lib' # R
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library

  autotools_skip_autoreconf
  autotools_build_relative_dir 'src'

  autotools_configure_options "--localstatedir=#{CREW_PREFIX}/var/krb5kdc \
      --enable-shared \
      --with-system-et \
      --with-system-ss \
      --without-system-verto"
end

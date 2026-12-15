require 'buildsystems/autotools'

class Krb5 < Autotools
  description 'Kerberos is a network authentication protocol.'
  homepage 'https://web.mit.edu/kerberos/'
  version '1.22.4-final'
  license 'openafs-krb5-a, BSD, MIT, OPENLDAP, BSD-2, HPND, BSD-4, ISC, RSA, CC-BY-SA-3.0 and BSD-2 or GPL-2+ )'
  compatibility 'all'
  source_url "https://web.mit.edu/kerberos/dist/krb5/#{version.gsub('-final', '').sub(/\.\d+$/, '')}/krb5-#{version.gsub('-final', '')}.tar.gz"
  source_sha256 'f5e132ab96875c4baeadaa14073ee90c10af30da69c1be931a19410fd47cd06d'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '84d6d298a891679f16373433e24e8642b37543af697ce5104161f1e938abc80e',
     armv7l: '84d6d298a891679f16373433e24e8642b37543af697ce5104161f1e938abc80e',
       i686: '0314e234a915c8bdbeb6e5b186bf0bc037e5b507fe700706b33401f18df3a1a3',
     x86_64: '54523892d94979ee1550e58306c136cfefe8c2cb16c119001ab9afad70f22a9a'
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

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
    aarch64: '3c20963216b6c534e26d5e62449a1e0f41849131b0c900d0ce1e56d5530ede44',
     armv7l: '3c20963216b6c534e26d5e62449a1e0f41849131b0c900d0ce1e56d5530ede44',
       i686: '5d065169a8947ebca2a264f2bcb88eafb058b4f137beed970d420366a1521140',
     x86_64: 'aa9d0c1916ae20904c3039b2a71aeaf2f437c5e3d23b6dbca08e124edc672107'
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

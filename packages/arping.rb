require 'buildsystems/autotools'

class Arping < Autotools
  description 'ARP Ping'
  homepage 'https://www.habets.pp.se/synscan/programs_arping.html'
  version '2.30'
  license 'GPL-2'
  compatibility 'all'
  source_url 'https://github.com/ThomasHabets/arping.git'
  git_hashtag "arping-#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'bba0ed3d6ba34c402745c6280f9d1ada7258a895ad71947febd7010026fb7f9e',
     armv7l: 'bba0ed3d6ba34c402745c6280f9d1ada7258a895ad71947febd7010026fb7f9e',
       i686: 'd76947042ec6d0fcc283df46444f749625f58d3f3a86a902a654ffedbf9e6f76',
     x86_64: 'c84042d8cd438f8f97ea71fc8837e5e8a1143765257da76eea9203ac344ee242'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'libcap' => :executable
  depends_on 'libnet' => :executable
  depends_on 'libpcap' => :executable
  depends_on 'libseccomp' => :executable

  autotools_configure_options "--prefix=#{CREW_PREFIX} --sbindir=#{CREW_PREFIX}/bin"
end

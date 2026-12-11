require 'buildsystems/autotools'

class Libunbound < Autotools
  description 'Unbound is a validating, recursive, and caching DNS resolver.'
  homepage 'https://nlnetlabs.nl/projects/unbound/about/'
  version '1.26.3'
  license 'BSD and GPL-2'
  compatibility 'all'
  source_url "https://nlnetlabs.nl/downloads/unbound/unbound-#{version}.tar.gz"
  source_sha256 '9a5d920d9bfbfda561a9e14fad286f3d76906d037c5a152c75c895539da5df04'
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '13309c22f6b65fbf6743429ddf45a909b7dced0bf75f7a012a2779c694f7ac47',
     armv7l: '13309c22f6b65fbf6743429ddf45a909b7dced0bf75f7a012a2779c694f7ac47',
       i686: '7684423e8fc0157a7b86320134b0d556b62117f049b893644b91f910f6323e95',
     x86_64: 'c165bcab6281a6fdc30aaed95f0bfb1f17cecdbd671e77d2fbbc28afc60ed15e'
  })

  depends_on 'expat' => :executable
  depends_on 'gcc_lib' # R
  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library

  autotools_configure_options '--enable-shared \
    --enable-static \
    --with-pic'

  def self.postinstall
    # Use IPv4 if default fails.
    system "#{CREW_PREFIX}/sbin/unbound-anchor -a '#{CREW_PREFIX}/etc/unbound/root.key' || #{CREW_PREFIX}/sbin/unbound-anchor -4 -a '#{CREW_PREFIX}/etc/unbound/root.key'"
  end
end

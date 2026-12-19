require 'buildsystems/autotools'

class Iperf3 < Autotools
  description 'iPerf3 is a tool for active measurements of the maximum achievable bandwidth on IP networks.'
  homepage 'https://iperf.fr'
  version '3.22.2'
  license 'BSD-3'
  compatibility 'aarch64 armv7l x86_64'
  source_url 'https://github.com/esnet/iperf.git'
  git_hashtag version
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '786f682ef28d03b2e54b79e952c3247d57fbfe9857c9e21ca736275630e0223c',
     armv7l: '786f682ef28d03b2e54b79e952c3247d57fbfe9857c9e21ca736275630e0223c',
     x86_64: 'd3e2b3ad497a89752fcd87e17a5f204ebdb0579b53848ca8f5880281ae295a33'
  })

  depends_on 'glibc' => :library
  depends_on 'glibc_lib' => :library
  depends_on 'openssl' => :library
end

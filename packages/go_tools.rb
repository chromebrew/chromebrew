require 'package'

class Go_tools < Package
  description 'Developer tools for the Go programming language'
  homepage 'https://github.com/golang/tools'
  version '0.54.0'
  license 'BSD'
  compatibility 'all'
  source_url 'https://github.com/golang/tools.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '9ca4b3fed88dfba514d47e8b7a019fa7d3d773ccebb4a5b57f660bdc0ca9f299',
     armv7l: '9ca4b3fed88dfba514d47e8b7a019fa7d3d773ccebb4a5b57f660bdc0ca9f299',
       i686: '8d97d0b9ecc967371bd97f7d0cc7b55282afdd1d51cbccb46e3cd2c1712ce345',
     x86_64: '18a574a47d06a4a1feb52449b81b12e5fe4c2b0462f4cd919acc7eaab1db067e'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'go' => :build

  def self.install
    system "GOBIN=#{CREW_DEST_PREFIX}/bin go install ./cmd..."
    FileUtils.mv "#{CREW_DEST_PREFIX}/bin/bundle", "#{CREW_DEST_PREFIX}/bin/go_bundle"
  end
end

require 'package'

class Tssh < Package
  description 'Highly OpenSSH-compatible client with extended features.'
  homepage 'https://trzsz.github.io/tssh'
  version '0.1.29'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/trzsz/trzsz-ssh.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'a936b0e6072c380b04ddf06ec8ac43a6e97267195c66b9e4aceafe71e6e51521',
     armv7l: 'a936b0e6072c380b04ddf06ec8ac43a6e97267195c66b9e4aceafe71e6e51521',
       i686: '459ac3bba8a5f053d046d256ed49153ff1b0ad0822f1fddee18a8c37a0c75261',
     x86_64: '2cd85c407233c0ba2e941638455c45e42ff6393eb04b77a2ad5f2d30339c9188'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'go' => :build

  def self.install
    system "go build -ldflags '-s -w' -o #{CREW_DEST_PREFIX}/bin/tssh ./cmd/tssh"
  end
end

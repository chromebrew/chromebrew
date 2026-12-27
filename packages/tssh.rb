require 'package'

class Tssh < Package
  description 'Highly OpenSSH-compatible client with extended features.'
  homepage 'https://trzsz.github.io/tssh'
  version '0.1.30'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/trzsz/trzsz-ssh.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '3154e25bfefe9960ff4c3d7b3967091b01b4df1e43217976e2bc004712bf1602',
     armv7l: '3154e25bfefe9960ff4c3d7b3967091b01b4df1e43217976e2bc004712bf1602',
       i686: 'eef38ad6af151261e24b27290d8dd6b12f782708e27dbb14af0be8ecefdc39f8',
     x86_64: '976864cfe3f4460c0f1088be19e6b6401ae6340b5ebbe5fc5f904161ec6e81d4'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'go' => :build

  def self.install
    system "go build -ldflags '-s -w' -o #{CREW_DEST_PREFIX}/bin/tssh ./cmd/tssh"
  end
end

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
    aarch64: 'abd822be064153d2858a60bb63eca26687bd1fc0e438bf500146cd37a8be9612',
     armv7l: 'abd822be064153d2858a60bb63eca26687bd1fc0e438bf500146cd37a8be9612',
       i686: '5f055be583bf92386026b29a800e40604e6c976ec4a2017376955ec37fa92a9e',
     x86_64: 'f77879c823260976313165b8cef6f20f78a7c46e82eb2e6e22c1011c3596ecda'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'go' => :build

  def self.install
    system "go build -ldflags '-s -w' -o #{CREW_DEST_PREFIX}/bin/tssh ./cmd/tssh"
  end
end

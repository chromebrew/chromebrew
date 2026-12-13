require 'buildsystems/rust'

class Broot < RUST
  description 'A new way to see and navigate directory trees'
  homepage 'https://dystroy.org/broot/'
  version '1.63.0'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/Canop/broot.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '587d74aed702725bfb4490d6d1209ff0d86ea9801b7cd7f5475e517f892a37eb',
     armv7l: '587d74aed702725bfb4490d6d1209ff0d86ea9801b7cd7f5475e517f892a37eb',
       i686: 'e63de6dd194c672100e0212fc5fa5afc1c1c1c432b332cfb3c6a79c0ca117eed',
     x86_64: 'd121f8245bb3b0448e381f30c13adbfc27f7b981e519828787345ca667966e0c'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'rust' => :build
  depends_on 'zlib' => :executable

  def self.postremove
    Package.agree_to_remove("#{CREW_PREFIX}/.config/broot")
  end
end

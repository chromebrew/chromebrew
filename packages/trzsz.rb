require 'package'

class Trzsz < Package
  description 'Simple file transfer tools, similar to lrzsz (rz/sz), and compatible with tmux.'
  homepage 'https://trzsz.github.io'
  version '1.2.1'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/trzsz/trzsz-go.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '8c416da3e0e142d9dd55c7ffb44bd3bb79a483ddf13cd22e72c6c40a8e60c502',
     armv7l: '8c416da3e0e142d9dd55c7ffb44bd3bb79a483ddf13cd22e72c6c40a8e60c502',
       i686: '1d7343cbed08af818f2836f989af99939cbc7dfa16785d961b068509522f02b2',
     x86_64: 'c051d66a167e518657297e1316c7f363b91daecc42415cffb860e665636498c3'
  })

  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'go' => :build

  def self.install
    system "go build -ldflags '-s -w' -o #{CREW_DEST_PREFIX}/bin/trz ./cmd/trz"
    system "go build -ldflags '-s -w' -o #{CREW_DEST_PREFIX}/bin/tsz ./cmd/tsz"
    system "go build -ldflags '-s -w' -o #{CREW_DEST_PREFIX}/bin/trzsz ./cmd/trzsz"
  end
end

require 'package'

class Trzsz < Package
  description 'Simple file transfer tools, similar to lrzsz (rz/sz), and compatible with tmux.'
  homepage 'https://trzsz.github.io'
  version '1.2.2'
  license 'MIT'
  compatibility 'all'
  source_url 'https://github.com/trzsz/trzsz-go.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: 'f086d9ebd6774829ad4a0805212ae91b02cf25916397d1bb9fe4e483446ccef1',
     armv7l: 'f086d9ebd6774829ad4a0805212ae91b02cf25916397d1bb9fe4e483446ccef1',
       i686: 'b87cb153b986a3b38694a12198a93c7816c279a04b33565b0b477d03c5f6ac98',
     x86_64: 'a3861bae569422855235cd22bd3070b9205b92de412006b4880a07d0e200672e'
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

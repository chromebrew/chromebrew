require 'package'

class Gopeed < Package
  description 'A modern download manager built with Golang and Flutter.'
  homepage 'https://gopeed.com/'
  version '2.1.0'
  license 'GPL-3.0'
  compatibility 'all'
  source_url 'https://github.com/GopeedLab/gopeed.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '11b243076d6646a77181cde9f6c8f2e2937c760695251c408a12312463420a75',
     armv7l: '11b243076d6646a77181cde9f6c8f2e2937c760695251c408a12312463420a75',
       i686: '11c950cf29a7cb3615893ea0cfb4095d8667d1edc6b4427a57840c7e2cc3f085',
     x86_64: 'af7fe5c39801ae1bb0041e402d2cd0214dcbbf105b0b7dadd50fa024d27a131b'
  })

  depends_on 'gcc_lib' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'go' => :build

  def self.install
    system "go build -C cmd/gopeed -o #{CREW_DEST_PREFIX}/bin/gopeed"
  end
end

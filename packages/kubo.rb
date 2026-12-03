require 'package'

class Kubo < Package
  description 'Daemon that stores and serves content-addressed data, with a CLI, HTTP Gateway, and RPC API'
  homepage 'https://docs.ipfs.tech/how-to/command-line-quick-start/'
  version '0.43.2'
  license 'MIT and Apache-2.0'
  compatibility 'all'
  source_url 'https://github.com/ipfs/kubo.git'
  git_hashtag "v#{version}"
  binary_compression 'tar.zst'

  binary_sha256({
    aarch64: '4fe4a8fbdeb5d108fce7df483323036d1ae575d7cb5d47a313156ee71c627e35',
     armv7l: '4fe4a8fbdeb5d108fce7df483323036d1ae575d7cb5d47a313156ee71c627e35',
       i686: 'd311c4a1ff86d8aa69453b5c63c046d64584c045e8f8861b9f8c72aa6fa39229',
     x86_64: '2d40c8c9ebefeff0cd54e1a507891c635ffd72e710d887ea4e2b2080860f053d'
  })

  depends_on 'fuse3' => :executable
  depends_on 'glibc' => :executable
  depends_on 'glibc_lib' => :executable
  depends_on 'go' => :build

  def self.build
    system "GOPATH=#{Dir.pwd} make build"
  end

  def self.install
    FileUtils.install 'cmd/ipfs/ipfs', "#{CREW_DEST_PREFIX}/bin/ipfs", mode: 0o755
  end
end

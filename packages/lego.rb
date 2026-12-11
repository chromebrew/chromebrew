require 'package'

class Lego < Package
  description "Let's Encrypt/ACME client and library written in Go"
  homepage 'https://go-acme.github.io/lego/'
  version '5.10.0'
  license 'MIT'
  compatibility 'all'
  source_url({
    aarch64: "https://github.com/go-acme/lego/releases/download/v#{version}/lego_v#{version}_linux_armv7.tar.gz",
     armv7l: "https://github.com/go-acme/lego/releases/download/v#{version}/lego_v#{version}_linux_armv7.tar.gz",
       i686: "https://github.com/go-acme/lego/releases/download/v#{version}/lego_v#{version}_linux_386.tar.gz",
     x86_64: "https://github.com/go-acme/lego/releases/download/v#{version}/lego_v#{version}_linux_amd64.tar.gz"
  })
  source_sha256({
    aarch64: 'e1750113e02f6a72f80ba1756853b4d308e5c755ed60a72f0d889e0e7ee97a9d',
     armv7l: 'e1750113e02f6a72f80ba1756853b4d308e5c755ed60a72f0d889e0e7ee97a9d',
       i686: '44680b6abc9eead45fbc3616bde6f7dcd2cecf0cb0d1ff64df77e2b6984fca6d',
     x86_64: '5a62f559ffd4df410e37ae299d79b8d8ce5fa1c8aa8498bd1422fc2df97a210d'
  })

  no_compile_needed
  no_shrink

  def self.install
    FileUtils.install 'lego', "#{CREW_DEST_PREFIX}/bin/lego", mode: 0o755
  end

  def self.postinstall
    ExitMessage.add "\nType 'lego' to get started.\n"
  end
end

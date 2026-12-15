require 'package'

class Lego < Package
  description "Let's Encrypt/ACME client and library written in Go"
  homepage 'https://go-acme.github.io/lego/'
  version '5.10.3'
  license 'MIT'
  compatibility 'all'
  source_url({
    aarch64: "https://github.com/go-acme/lego/releases/download/v#{version}/lego_v#{version}_linux_armv7.tar.gz",
     armv7l: "https://github.com/go-acme/lego/releases/download/v#{version}/lego_v#{version}_linux_armv7.tar.gz",
       i686: "https://github.com/go-acme/lego/releases/download/v#{version}/lego_v#{version}_linux_386.tar.gz",
     x86_64: "https://github.com/go-acme/lego/releases/download/v#{version}/lego_v#{version}_linux_amd64.tar.gz"
  })
  source_sha256({
    aarch64: 'cee174c4014bc5007e02edc5d3e073c80f35ff86423ba7e3b930a1cb31347eb1',
     armv7l: 'cee174c4014bc5007e02edc5d3e073c80f35ff86423ba7e3b930a1cb31347eb1',
       i686: '5ecc590bc1aa4d4b8e72cc90194e979ceac86bb34eb63ffbdfb64209e2d88156',
     x86_64: '7cc659e72831edb002a772269b8c23eddb258f620ab2b3406bda52ea3223aa24'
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

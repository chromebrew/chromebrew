require 'package'

class Github_cli < Package
  description 'Official Github CLI tool'
  homepage 'https://cli.github.com/'
  version '2.107.0'
  license 'MIT'
  compatibility 'all'
  source_url({
    aarch64: "https://github.com/cli/cli/releases/download/v#{version}/gh_#{version}_linux_armv6.tar.gz",
     armv7l: "https://github.com/cli/cli/releases/download/v#{version}/gh_#{version}_linux_armv6.tar.gz",
       i686: "https://github.com/cli/cli/releases/download/v#{version}/gh_#{version}_linux_386.tar.gz",
     x86_64: "https://github.com/cli/cli/releases/download/v#{version}/gh_#{version}_linux_amd64.tar.gz"
  })
  source_sha256({
    aarch64: 'e617ca4e483f60211854b9921f36bdb47fd94ab4d9d7b5d3274f55491715c198',
     armv7l: 'e617ca4e483f60211854b9921f36bdb47fd94ab4d9d7b5d3274f55491715c198',
       i686: '514a8ddf8145ec383f8cb501fc25bd515892c0b8d067a8ac23e0941eb6f0ff6c',
     x86_64: '3ff57ee1d323cf8ccb836f8fa4e59b9490aec0ebf596478e90f2ddd796bbb270'
  })

  no_compile_needed
  no_shrink
  no_strip # ./usr/local/bin/gh: 1: ./usr/local/bin/gh: Syntax error: redirection unexpected (expecting ")")

  def self.install
    FileUtils.install 'bin/gh', "#{CREW_DEST_PREFIX}/bin/gh", mode: 0o755
    FileUtils.mv 'share', CREW_DEST_PREFIX
  end
end

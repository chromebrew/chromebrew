require 'package'

class Dapr < Package
  description 'Command-line tools for Dapr.'
  homepage 'https://dapr.io/'
  version '1.19.1'
  license 'Apache-2.0'
  compatibility 'aarch64 armv7l x86_64'
  source_url({
    aarch64: "https://github.com/dapr/cli/releases/download/v#{version}/dapr_linux_arm.tar.gz",
     armv7l: "https://github.com/dapr/cli/releases/download/v#{version}/dapr_linux_arm.tar.gz",
     x86_64: "https://github.com/dapr/cli/releases/download/v#{version}/dapr_linux_amd64.tar.gz"
  })
  source_sha256({
    aarch64: '63843702cc95c2de6b1271a6b3f2093765d88dbbc4c728196c932f9870c88980',
     armv7l: '63843702cc95c2de6b1271a6b3f2093765d88dbbc4c728196c932f9870c88980',
     x86_64: '6e9a339d261e430e5914909cc4443572573c197c174c3e14504c34116831de3b'
  })

  def self.install
    FileUtils.install 'dapr', "#{CREW_DEST_PREFIX}/bin/dapr", mode: 0o755
  end

  def self.postinstall
    ExitMessage.add "\nType 'dapr -h' to get started.\n"
  end
end

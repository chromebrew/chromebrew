require 'package'

class Glow < Package
  description 'Glow is a terminal based markdown reader.'
  homepage 'https://github.com/charmbracelet/glow'
  version '3.1.0'
  license 'MIT'
  compatibility 'all'
  source_url({
    aarch64: "https://github.com/charmbracelet/glow/releases/download/v#{version}/glow_#{version}_Linux_arm.tar.gz",
     armv7l: "https://github.com/charmbracelet/glow/releases/download/v#{version}/glow_#{version}_Linux_arm.tar.gz",
       i686: "https://github.com/charmbracelet/glow/releases/download/v#{version}/glow_#{version}_Linux_i386.tar.gz",
     x86_64: "https://github.com/charmbracelet/glow/releases/download/v#{version}/glow_#{version}_Linux_x86_64.tar.gz"
  })
  source_sha256({
    aarch64: '1a9334e077ece378d15d011c22525c3339d95f0484ca4db56ccd01e7aac8a09d',
     armv7l: '1a9334e077ece378d15d011c22525c3339d95f0484ca4db56ccd01e7aac8a09d',
       i686: 'f009e817c457f52950f9f3d7e3a69f8d3b459d1164ae27a6151e595b204c309d',
     x86_64: 'cd7d25a9dda31e658b543b22628838f84fb4752d531ddbef882c3ef8133096d7'
  })

  no_compile_needed

  def self.install
    FileUtils.install 'glow', "#{CREW_DEST_PREFIX}/bin/glow", mode: 0o755
  end
end

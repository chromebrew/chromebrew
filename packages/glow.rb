require 'package'

class Glow < Package
  description 'Glow is a terminal based markdown reader.'
  homepage 'https://github.com/charmbracelet/glow'
  version '3.1.1'
  license 'MIT'
  compatibility 'all'
  source_url({
    aarch64: "https://github.com/charmbracelet/glow/releases/download/v#{version}/glow_#{version}_Linux_arm.tar.gz",
     armv7l: "https://github.com/charmbracelet/glow/releases/download/v#{version}/glow_#{version}_Linux_arm.tar.gz",
       i686: "https://github.com/charmbracelet/glow/releases/download/v#{version}/glow_#{version}_Linux_i386.tar.gz",
     x86_64: "https://github.com/charmbracelet/glow/releases/download/v#{version}/glow_#{version}_Linux_x86_64.tar.gz"
  })
  source_sha256({
    aarch64: '605250aba780681e71eb956aacb977ab5aeb65fc1f5f77283d35faecf1c8c0ae',
     armv7l: '605250aba780681e71eb956aacb977ab5aeb65fc1f5f77283d35faecf1c8c0ae',
       i686: '26aa51994ee9bbf32a961928087d74c91ab20777e4d8643767e7e8b185168356',
     x86_64: '0eafdea6f82368a37e988c55c27def515bc04665c83192d1099a9029a879525d'
  })

  no_compile_needed

  def self.install
    FileUtils.install 'glow', "#{CREW_DEST_PREFIX}/bin/glow", mode: 0o755
  end
end

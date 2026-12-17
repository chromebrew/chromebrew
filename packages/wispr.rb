require 'package'

class Wispr < Package
  description 'With Wispr Flow, turn speech into polished text everywhere.'
  homepage 'https://wispr.ai/'
  version '1.6.1865'
  license 'Wispr Flow Terms of Service'
  compatibility 'x86_64'
  source_url "https://dl.wisprflow.com/wispr-flow/linux/x64/WisprFlow-#{version}-x64.AppImage"
  source_sha256 'cb035d3a7f57d1a2c0a214a66b10db30a2a9943b1f212e8b2c926091ead137e7'

  no_compile_needed

  depends_on 'gtk3' => :executable
  depends_on 'sommelier' => :logical

  def self.build
    File.write 'wispr.sh', <<~EOF
      #!/bin/bash
      cd #{CREW_PREFIX}/share/wispr
      GDK_BACKEND=x11 ./AppRun --no-sandbox "$@"
    EOF
  end

  def self.install
    FileUtils.mkdir_p CREW_DEST_PREFIX
    FileUtils.mv 'usr/share', CREW_DEST_PREFIX
    FileUtils.install 'ai.wispr.Flow.desktop', "#{CREW_DEST_PREFIX}/share/applications/ai.wispr.Flow.desktop", mode: 0o644
    FileUtils.install 'wispr-flow.png', "#{CREW_DEST_PREFIX}/share/icons/wispr-flow.png", mode: 0o644
    FileUtils.install 'wispr.sh', "#{CREW_DEST_PREFIX}/bin/wispr", mode: 0o755
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/wispr"
    FileUtils.mv Dir['*'], "#{CREW_DEST_PREFIX}/share/wispr"
  end

  def self.postinstall
    ExitMessage.add "\nType 'wispr' to get started.\n"
  end

  def self.postremove
    Package.agree_to_remove("#{HOME}/.config/Wispr Flow")
  end
end

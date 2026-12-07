require 'package'

class Warp < Package
  description 'An open-source terminal built for AI-assisted software development.'
  homepage 'https://www.warp.dev/'
  version '0.2026.12.02.08.21.stable_02'
  license 'AGPL-3.0, MIT'
  compatibility 'x86_64'
  min_glibc '2.28'
  source_url "https://releases.warp.dev/stable/v#{version}/Warp-x86_64.AppImage"
  source_sha256 '0c0b172c2016661e23e36d5b42574d396c75aad482e4252dda1e88783ed8587b'

  no_compile_needed
  no_shrink

  depends_on 'gtk3' => :executable
  depends_on 'sommelier' => :logical

  def self.build
    File.write 'warp.sh', <<~EOF
      #!/bin/bash
      cd #{CREW_PREFIX}/share/warp
      GDK_BACKEND=x11 ./warp "$@"
    EOF
  end

  def self.install
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/bin"
    FileUtils.mv 'usr/share', CREW_DEST_PREFIX
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/warp"
    FileUtils.mv 'opt/warpdotdev/warp-terminal/warp', "#{CREW_DEST_PREFIX}/share/warp"
    FileUtils.install 'warp.sh', "#{CREW_DEST_PREFIX}/bin/warp", mode: 0o755
    FileUtils.mv Dir['*'], "#{CREW_DEST_PREFIX}/share/warp"
  end

  def self.postinstall
    ExitMessage.add "\nType 'warp' to get started.\n"
  end

  def self.postremove
    Package.agree_to_remove("#{HOME}/.cache/warp-terminal")
    Package.agree_to_remove("#{HOME}/.config/warp-terminal")
  end
end

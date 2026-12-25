require 'package'

class Kimi_desktop < Package
  description 'Kimi Code is an intelligent programming service provided specifically for developers'
  homepage 'https://www.kimi.com/code'
  version '1.8.0'
  license 'MIT'
  compatibility 'x86_64'
  min_glibc '2.28'
  source_url "https://github.com/MoonshotAI/kimi-code/releases/download/kimi-code-desktop%40#{version}/KimiCode-#{version}-linux-x86_64.AppImage"
  git_hashtag "kimi-code-desktop@#{version}"

  depends_on 'gtk3' => :executable
  depends_on 'sommelier' => :logical

  no_compile_needed
  no_shrink

  def self.build
    File.write 'kimi-desktop.sh', <<~EOF
      #!/bin/bash
      cd #{CREW_PREFIX}/share/kimi-desktop
      GDK_BACKEND=x11 ./AppRun --no-sandbox "$@"
    EOF
  end

  def self.install
    FileUtils.install 'kimi-desktop.sh', "#{CREW_DEST_PREFIX}/bin/kimi-desktop", mode: 0o755
    FileUtils.install 'kimi-code.png', "#{CREW_DEST_PREFIX}/share/icons/kimi-code.png", mode: 0o644
    FileUtils.install 'kimi-code.desktop', "#{CREW_DEST_PREFIX}/share/applications/kimi-code.desktop", mode: 0o755
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/kimi-desktop"
    FileUtils.mv Dir['*'], "#{CREW_DEST_PREFIX}/share/kimi-desktop"
  end

  def self.postinstall
    ExitMessage.add "\nType 'kimi-desktop' to get started.\n"
  end

  def self.postremove
    Package.agree_to_remove("#{HOME}/.kimi-code")
  end
end

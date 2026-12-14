require 'package'

class Zcode < Package
  description 'ZCode is next-gen vibe coding for complex goals - with multiple agents and control from anywhere.'
  homepage 'https://zcode.z.ai/'
  version '4.2.0'
  license 'ZCode Terms of Service'
  compatibility 'x86_64'
  source_url "https://cdn-zcode.z.ai/zcode/electron/releases/#{version}/linux-x64/ZCode-#{version}-linux-x64.AppImage"
  source_sha256 '36ad563f459755c069df179cabce28c51c508eb3c10094c83c9cc4ada6897d4c'

  no_compile_needed

  depends_on 'gtk3' => :executable
  depends_on 'sommelier' => :logical

  def self.build
    File.write 'zcode.sh', <<~EOF
      #!/bin/bash
      cd #{CREW_PREFIX}/share/zcode
      GDK_BACKEND=x11 ./zcode --no-sandbox "$@"
    EOF
  end

  def self.install
    FileUtils.mkdir_p CREW_DEST_PREFIX
    FileUtils.mv 'usr/share', CREW_DEST_PREFIX
    FileUtils.install 'zcode.desktop', "#{CREW_DEST_PREFIX}/share/applications/zcode.desktop", mode: 0o644
    FileUtils.install 'zcode.sh', "#{CREW_DEST_PREFIX}/bin/zcode", mode: 0o755
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/zcode"
    FileUtils.mv Dir['*'], "#{CREW_DEST_PREFIX}/share/zcode"
  end

  def self.postinstall
    ExitMessage.add "\nType 'zcode' to get started.\n"
  end
end

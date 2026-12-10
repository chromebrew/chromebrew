require 'package'

class Devin_desktop < Package
  description 'Agent Development Environment for local and cloud agents'
  homepage 'https://devin.ai/desktop'
  version '3.16.16'
  license 'Cognition Terms of Service'
  compatibility 'x86_64'
  min_glibc '2.28'
  # To get the latest version, run the following:
  # curl -Ls https://windsurf-stable.codeium.com/api/update/linux-x64/stable/latest | jq -r .windsurfVersion
  # curl -Ls https://windsurf-stable.codeium.com/api/update/linux-x64/stable/latest | jq -r .url
  # curl -Ls https://windsurf-stable.codeium.com/api/update/linux-x64/stable/latest | jq -r .sha256hash
  source_url 'https://windsurf-stable.codeiumdata.com/linux-x64/stable/37875ab7ce1e905092aec1eeb40198d22417fee3-7b0d0aa80610ce183564bd66dae8cdc3/Devin-linux-x64-3.16.16.tar.gz'
  source_sha256 '93be2354678d65edafc7f21e4477e6b615bd2b2e0f638f01c981dffc8f5ec383'

  depends_on 'gtk3' => :executable
  depends_on 'sommelier' => :logical

  no_compile_needed
  no_shrink

  def self.build
    File.write 'devin-desktop.sh', <<~EOF
      #!/bin/bash
      cd #{CREW_PREFIX}/share/devin-desktop
      GDK_BACKEND=x11 ./devin-desktop --no-sandbox "$@"
    EOF
  end

  def self.install
    FileUtils.install 'devin-desktop.sh', "#{CREW_DEST_PREFIX}/bin/devin-desktop", mode: 0o755
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/devin-desktop"
    FileUtils.mv Dir['*'], "#{CREW_DEST_PREFIX}/share/devin-desktop"
  end

  def self.postinstal
    ExitMessage.add "\nType 'devin-desktop' to get started.\n"
  end

  def self.postremove
    Package.agree_to_remove("#{HOME}/.codeium")
    Package.agree_to_remove("#{HOME}/.devin")
    Package.agree_to_remove("#{HOME}/.devin-shared")
  end
end

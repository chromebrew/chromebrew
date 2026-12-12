require 'package'

class Cloudroom < Package
  description 'Cloud agents for any harness. Claude Code, Codex, Pi, and OpenCode run in isolated sandboxes'
  homepage 'https://www.cloudroom.dev/'
  version '200'
  license 'Apache-2.0'
  compatibility 'x86_64'
  min_glibc '2.29'
  source_url "https://github.com/davidondrej/cloudroom/releases/download/gui-v#{version}/Cloudroom-v#{version}-x86_64.AppImage"
  source_sha256 '52465011db294f11be363bba11b6b5732ab0315c8fe9baa3f86017fdf67982c6'

  no_compile_needed
  no_shrink

  depends_on 'gtk3' => :executable
  depends_on 'sommelier' => :logical

  def self.patch
    system "sed -i 's,AppRun,cloudroom,' cloudroom.desktop"
    system "sed -i '24iAPPDIR=#{CREW_PREFIX}/share/cloudroom' AppRun"
  end

  def self.build
    File.write 'cloudroom.sh', <<~EOF
      #!/bin/bash
      cd #{CREW_PREFIX}/share/cloudroom
      GDK_BACKEND=x11 ./AppRun "$@"
    EOF
  end

  def self.install
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/bin"
    FileUtils.cp_r 'usr/share', CREW_DEST_PREFIX
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/cloudroom"
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/applications"
    FileUtils.mv 'cloudroom.desktop', "#{CREW_DEST_PREFIX}/share/applications"
    FileUtils.install 'cloudroom.sh', "#{CREW_DEST_PREFIX}/bin/cloudroom", mode: 0o755
    FileUtils.mv Dir['*'], "#{CREW_DEST_PREFIX}/share/cloudroom"
  end

  def self.postinstall
    ExitMessage.add "\nType 'cloudroom' to get started.\n"
  end

  def self.postremove
    config_dir = "#{HOME}/.gui-cloudroom"
    if Dir.exist?(config_dir)
      puts "\nWARNING: This will remove ALL cloudroom data in #{config_dir}!".orange
      Package.agree_to_remove(config_dir)
    end
  end
end

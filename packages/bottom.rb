require 'package'

class Bottom < Package
  description 'Yet another cross-platform graphical process/system monitor.'
  homepage 'https://github.com/ClementTsang/bottom'
  version '0.16.1'
  license 'MIT'
  compatibility 'aarch64 armv7l x86_64'
  min_glibc '2.28'
  source_url({
    aarch64: "https://github.com/ClementTsang/bottom/releases/download/#{version}/bottom_armv7-unknown-linux-gnueabihf.tar.gz",
     armv7l: "https://github.com/ClementTsang/bottom/releases/download/#{version}/bottom_armv7-unknown-linux-gnueabihf.tar.gz",
     x86_64: "https://github.com/ClementTsang/bottom/releases/download/#{version}/bottom_x86_64-unknown-linux-gnu.tar.gz"
  })
  source_sha256({
    aarch64: 'a4b1b4b8ab3e3304b9be0c4e02d188f3602f3ebd120f2adeda6ee03304e33a50',
     armv7l: 'a4b1b4b8ab3e3304b9be0c4e02d188f3602f3ebd120f2adeda6ee03304e33a50',
     x86_64: '7e0b3307950d458a97dd0a764a1c9a9427d61eb43d8e314e092059149f325b16'
  })

  no_compile_needed
  no_shrink
  print_source_bashrc

  def self.install
    FileUtils.install 'btm', "#{CREW_DEST_PREFIX}/bin/btm", mode: 0o755
    FileUtils.install 'completion/btm.bash', "#{CREW_DEST_PREFIX}/etc/bash.d/btm.bash", mode: 0o644
  end

  def self.postinstall
    ExitMessage.add "\nType 'btm' to get started.\n"
  end
end

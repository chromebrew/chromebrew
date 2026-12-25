require 'package'

class Bottom < Package
  description 'Yet another cross-platform graphical process/system monitor.'
  homepage 'https://github.com/ClementTsang/bottom'
  version '0.16.0'
  license 'MIT'
  compatibility 'aarch64 armv7l x86_64'
  min_glibc '2.28'
  source_url({
    aarch64: "https://github.com/ClementTsang/bottom/releases/download/#{version}/bottom_armv7-unknown-linux-gnueabihf.tar.gz",
     armv7l: "https://github.com/ClementTsang/bottom/releases/download/#{version}/bottom_armv7-unknown-linux-gnueabihf.tar.gz",
     x86_64: "https://github.com/ClementTsang/bottom/releases/download/#{version}/bottom_x86_64-unknown-linux-gnu.tar.gz"
  })
  source_sha256({
    aarch64: '5d4222265f691f8fff8a9f235a12646cff552b4e77c4b37828ca72ca533d1fda',
     armv7l: '5d4222265f691f8fff8a9f235a12646cff552b4e77c4b37828ca72ca533d1fda',
     x86_64: '4d81e693b797f73e9c12afbf10d808ca03d0ebfc3d3c9ea0dfaae849508dcf2c'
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

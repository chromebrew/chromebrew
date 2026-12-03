require 'package'

class Hyperfine < Package
  description 'A command-line benchmarking tool'
  homepage 'https://github.com/sharkdp/hyperfine'
  version '2.0.0'
  license 'Apache-2.0, MIT'
  compatibility 'all'
  source_url({
    aarch64: "https://github.com/sharkdp/hyperfine/releases/download/v#{version}/hyperfine-v#{version}-arm-unknown-linux-gnueabihf.tar.gz",
     armv7l: "https://github.com/sharkdp/hyperfine/releases/download/v#{version}/hyperfine-v#{version}-arm-unknown-linux-gnueabihf.tar.gz",
       i686: "https://github.com/sharkdp/hyperfine/releases/download/v#{version}/hyperfine-v#{version}-i686-unknown-linux-gnu.tar.gz",
     x86_64: "https://github.com/sharkdp/hyperfine/releases/download/v#{version}/hyperfine-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
  })
  source_sha256({
    aarch64: '96f4508441f8d0728ac185889467d2799d201d5687acc4ea3194a2b9efafb22a',
     armv7l: '96f4508441f8d0728ac185889467d2799d201d5687acc4ea3194a2b9efafb22a',
       i686: '5b455489e8d2ad28c5865d7566c4e80dea8d8ef9b134eb716dc650856e4c332d',
     x86_64: 'ae2beda2ac99c098427e4f755244552daf20e514422889cca6d44421e2d93c87'
  })

  no_compile_needed
  no_shrink
  print_source_bashrc

  def self.install
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/bin"
    FileUtils.mkdir_p "#{CREW_DEST_MAN_PREFIX}/man1"
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/etc/bash.d"
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/hyperfine"
    FileUtils.mv 'hyperfine', "#{CREW_DEST_PREFIX}/bin"
    FileUtils.mv 'hyperfine.1', "#{CREW_DEST_MAN_PREFIX}/man1"
    FileUtils.mv 'autocomplete/hyperfine.bash', "#{CREW_DEST_PREFIX}/etc/bash.d/10-hyperfine"
    FileUtils.rm_rf 'autocomplete'
    FileUtils.mv Dir['*'], "#{CREW_DEST_PREFIX}/share/hyperfine"
  end

  def self.postinstall
    ExitMessage.add "\nType 'hyperfine -h' to get started.\n"
  end
end

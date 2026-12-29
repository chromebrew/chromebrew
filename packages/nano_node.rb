require 'package'

class Nano_node < Package
  description 'Node and RPC server for Nano (XNO), a feeless cryptocurrency with near-instant final payments.'
  homepage 'https://nano.org/'
  version '28.2'
  license 'BSD-3-Clause'
  compatibility 'x86_64'
  min_glibc '2.34'
  source_url "https://github.com/nanocurrency/nano-node/releases/download/V#{version}/nano-node-V#{version}-Linux.tar.bz2"
  source_sha256 '3bb13a2bb8557e7074abe55d5117ec0fd5e132b9067c50e2161f6b2dcf667756'

  no_compile_needed
  no_shrink

  def self.install
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/bin"
    FileUtils.mkdir_p "#{CREW_DEST_PREFIX}/share/nano_node"
    FileUtils.install 'bin/nano_node', "#{CREW_DEST_PREFIX}/bin/nano_node", mode: 0o755
    FileUtils.install 'bin/nano_rpc', "#{CREW_DEST_PREFIX}/bin/nano_rpc", mode: 0o755
    FileUtils.install Dir['*.toml.sample'], "#{CREW_DEST_PREFIX}/share/nano_node", mode: 0o644
  end

  def self.postinstall
    ExitMessage.add <<~EOM

      Type 'nano_node --daemon' to start the node. It keeps its ledger and config in ~/Nano.
      Sample configs are in #{CREW_PREFIX}/share/nano_node.
    EOM
  end
end

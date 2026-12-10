require 'package'

class Devin_cli < Package
  description 'The AI software engineer in your terminal, with every frontier model.'
  homepage 'https://devin.ai/cli'
  version '3000.16.16'
  license 'Cognition Terms of Service'
  compatibility 'x86_64'
  source_url "https://static.devin.ai/cli/#{version}/devin-#{version}-x86_64-unknown-linux.tar.gz"
  source_sha256 '1cb9f1395caa1b430154fd8c9420d1f174d5b6a4fa211f472a4bfe957bc84c45'

  no_compile_needed

  def self.install
    FileUtils.install 'bin/devin', "#{CREW_DEST_PREFIX}/bin/devin", mode: 0o755
    FileUtils.mv %w[libexec share], CREW_DEST_PREFIX
  end

  def self.postinstall
    ExitMessage.add "\nType 'devin' to get started.\n"
  end
end
